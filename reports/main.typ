/////////////
// Imports //
/////////////
#import "@preview/adaptable-pset:0.2.0": *
#import "@preview/physica:0.9.8": *
#import "@preview/unify:0.8.1": *
#import "@preview/codly:1.3.0": *
#import "@preview/codly-languages:0.1.1": *
#show: codly-init.with()
#codly(languages: codly-languages)

/////////////////
// Maths Setup //
/////////////////

// upright vectors
#let vectorboldupright(a) = vb($upright(#a)$)
#let vbu = vectorboldupright
#let vectorunitupright(a) = vu($upright(#a)$)
#let vuu = vectorunitupright
#let vectorarrowupright(a) = va($upright(#a)$)
#let vau = vectorarrowupright

// automatically use square brackets for vectors and matrices
#set math.vec(delim: "[")
#set math.mat(delim: "[")
#let vecrowOld = vecrow
#let vecrow = vecrowOld.with(delim: "[")

// unit format
#let unit = unit.with(per: "/")
#let num = num.with(thousandsep: ",")
#let qty = qty.with(per: "/", thousandsep: ",")
#let numrange = numrange.with(delimiter: "\"to\"", thousandsep: ",")
#let qtyrange = qtyrange.with(per: "/", delimiter: "\"to\"", thousandsep: ",")

// custom units
#add-unit("decibelIsotropic", "dBi", "upright(\"dBi\")", space: true)
#add-unit("decibelWatt", "dBW", "upright(\"dBW\")", space: true)
#add-unit("bit", "b", "upright(\"bit\")", space: true)
#add-unit("byte", "B", "upright(\"B\")", space: true)

////////////////////
// Document Setup //
////////////////////

// assignment info
#show: homework.with(
    title: "HW00",
    author: "Vai Srivastava",
    collaborators: [],
    course-id: "Course: Description",
    instructor: "Instructor",
    semester: "Fall 2026",
    due-time: datetime(
        // due date
        year: 2026,
        month: 01,
        day: 01,

        // due time
        hour: 23,
        minute: 59,
        second: 00,
    ).display(
        "[month repr:long] [day padding:zero], [year] at [hour repr:24]:[minute padding:zero]:[second padding:zero]",
    ),

    // (defaults to A4)
    paper-size: "us-letter",
)

// document settings
#set text(font: "New Computer Modern", size: 10pt)
#set enum(numbering: "a)")
#show link: underline

// problem headings
#let probOld = prob
#let prob = prob.with(color: black)

////////////////////////////
// The Assignment Itself: //
// Problems and Solutions //
////////////////////////////

#prob(title: [
    Parts
    #emph[(\# pts)]
])[

    +
        Instructions
        #emph[(\# pts)]
    <hwk:p01a>

    +
        Instructions
        #emph[(\# pts)]
    <hwk:p01b>

] <hwk:p01>

+
    Answer
    $
        "ans" = qty(42, "m") quad qed
    $
<hwk:s01a>

+
    Answer
    $
        y = sin(x) quad qed
    $
<hwk:s01b>

#pagebreak(weak: true)

#prob(title: [
    Code
    #emph[(\# pts)]
])[

    Instructions

] <hwk:p02>

Answer

As shown in #link(<hwk:s01b>, "Problem 1, Part B"), $y = sin(x)$:

#figure(
    image("../outputs/figures/s02.png", width: 65%),
    caption: [Sine Wave for $x = [0, 10]$],
) <fig:s02>

#raw(read("../outputs/text/s02.txt"), block: true) <code:s02>

#pagebreak(weak: true)

== Code

For the sake of brevity, only the code files that are key to the analysis are included below. However, in the spirit of completeness, the repository containing the complete data, source code, and report typsetting for this assignment can be found at #link("https://github.com/vaisriv/<HW_ASSIGNMENT>", "github:vaisriv/<HW_ASSIGNMENT>").

#codly(header: [./src/index.py])
#raw(read("../src/index.py"), block: true, lang: "python") <code:index.py>
