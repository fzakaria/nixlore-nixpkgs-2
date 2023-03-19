From: "jeff-hykin" <jeff-hykin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: There isn't a clear canonical way to refer to a specific package version.
Date: Sun, 19 Mar 2023 22:21:32 +0000
Message-ID: <93327.c1475416563@nixpkgs.nixlore.dev>
In-Reply-To: <93327@nixpkgs.nixlore.dev>
References: <93327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93327#issuecomment-1475416563
X-GitHub-Login: jeff-hykin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After 3 years a lot has changed, but I've never stopped thinking about (or stopped running into) this problem. Literally as I'm writing this I'm waiting on a nix-shell building python 3.7 using a nixpkgs commit from 2018. The LD_LIBRARY_PATH issue you mention @SuperSandro2000 is very present as well.

> >    If nix can't meet that need, then I'm just going to use something like brew, apt, or pacman that has a larger package base

> That is wrong, depending on how you count packages, nixpkgs is biggest package repository and closely behind is the AUR.

I didn't mean this as an attack but rather a statement of practicality; even right now I'm having to use apt-get and pyenv while I'm unable to get python3.7 working in nix-shell. Doesn't mean I'm not trying to get it working in nix, it just means I can't rely on it. "Bigger" is just the number of times I can brew install/apt-get/pacman something, but can't nix-install the same thing (like the arduino-ide on M1 or the moveit simulator for ROS). Maybe including pacman in the list was unfair as I don't use it all that often.

> the only actionable things

I do want to focus this issue on the actionable items instead of complaints.

> would require creating a RFC because they changes they require are beyond big

I agree, there is no quick fix, even just making a full roadmap at this moment is impossible because there is so much to do.
That said, actions can (and are) being taken, so here's what I've noticed and what I have been exploring.

## Action Item 1: Solve the LD_LIBRARY_PATH (permanently)

I have spent a lot of time learning about dynamic linking, glib, ldd, patchelf etc specifically for this problem. I still have a lot left to learn, like getting caught up with how [nix-ld](https://github.com/Mic92/nix-ld) works, and if it can be used for this. Based on what I do understand, it seems very much possible that the whole LD_LIBRARY_PATH problem is solvable by constantly updating the RPATH, rather than having lib files that break whenever LD_LIBRARY_PATH is specified. "Possible' doesn't mean without major complications. Instructions that would normally say "add X to your LD_LIBRARY_PATH" will need to be converted into running a patching tool that changes the RPATH for things like .venv files, and if patching existing nixpkgs files, a tool will need to create new derivations with the modified RPATHS. Again, I still don't see anything that makes it impossible and I've been exploring it with some hacked together tools since I often have to mix and match nix commit versions to get packages I need.

I think mixing versions of nixpkgs is necessary to meet all the practical situations of real-life projects, and this is a step towards making it feasible for users who know nothing about dynamic libraries.

If you think this is impossible (literally impossible not just impractical) I'd be happy to hear about it @SuperSandro2000

## Action Item 2: Solve "a search through the source code in worst case"

> This is essentially fixed

It is not fixed.

Great progress has been made, and I'll discuss actions in a moment, but it is necessary to make it clear searching (not even searching for a version) is **still a major problem for nixpkgs**. This one I've spent the most time on, and have (what I think is) a good grasp on.

### Action Item 2.1: Binary Name search

The smaller aspect of binary name search is one of the problems I believe has been effectively solved. For example, back in 2020 it was extremely difficult for me to find a package for `ls` because there was no package named `ls`. At the time I ended up installing `lscolors` as a makeshift solution because thats all I could find. Now, using search.nixos.org, searching for `ls` returns `coreutils-full` as the first result which is what I would've wanted in the first place. A fantastic improvement.

### Problem 2.2: Nested Attributes

Now, lets search for another common package `AVFoundation` for MacOS. It is needed quite frequently for building and does exist on nixpkgs with an exact attribute-name match.

https://user-images.githubusercontent.com/17692058/226204633-04a7645e-1757-4de5-80f4-3c266fc90d67.png

As a user I would probably conclude Nixpkgs just doesn't have it, but lets try searching for it using Github anyways.
https://user-images.githubusercontent.com/17692058/226204685-cedcba30-29e6-4536-b33e-122e54dbb40a.png

None of the first several results give hints as to what to put for `nix-env -iA`. I'll leave it as an exercise for the reader to figure out the attribute path.

Mechanical, electrical, and civil engineers use apt-get all the time without ever knowing what "grep" is or how to use it, much less vim/git. Yet a common package on nix requires someone to understand advanced file grepping, cloning repos, and/or inner knowledge of how nix structures itself to come up with more clever searches that narrow down the results. I will consider this an issue worth solving as long as this remains the case.

### Action Item 2.3: Uniformity

Part of the problem with matching nested attributes (causing the problem above) is the lack of uniformity across packages. There is a recent [RFC for flattening Nixpkgs](https://github.com/NixOS/rfcs/pull/140) into a uniform structure, that is a major step in the right direction for both maintainability and making it easier to search. That said, it doesn't address nested packages yet.

Right now nixpkgs is still spagetti, uniform packages helps a lot but there's no clearly communicated difference between a package used by nobody and a package that is essential just for `stdenv` to exist, or a folder with a default.nix that isn't even a package. More confusingly are the packages that are unnecessarily both core and non-core because they're run multiple times using fixpoint recusion. Two months ago I created [nixpkgs-skeleton](https://github.com/jeff-hykin/nixpkgs-skeleton) to try and slice through this confusion to help myself and others understand what parts of nixpkgs were "core". Its a far cry from cleaning everything up but its a start.

### Action Item 2.4: Indexing & Exploration

To create a searchable interface, there needs to be some way of exploring nixpkgs, and there's at least 2.

1. Through nix evaluation
2. Through static anaylsis

### Action Item 2.4.1.1: Static Analysis: Tree Sitter

Last month I finally made a static anaylsis breakthrough getting the nix-tree-sitter running (written by someone else) and using it to create a [nix-bundler system](https://github.com/jeff-hykin/snowball/blob/f5c9184acdfe0052031c30b87f46ae747b6aef2e/tools.js#L387) (simlar to how javascript bundlers work). This is the basis for extracting information about nested package attributes, but has some common static analysis problems I'll mention in 2.4.1.3.

### Action Item 2.4.1.2: Static Analysis: RNix

One week after that I found out about the [rnix-parser](https://github.com/nix-community/rnix-parser) which is a more comprehensive parser written in rust. Its what is being used for automatic re-writes for making the nixpkgs structure flat.

### Action Item 2.4.1.3: Static Analysis: Problems

There's at least two problems that hurt static analysis significantly.

1. The `with` keyword (syntactic sugar) ruins static analysis. Its impossible to know the source of a variable inside mutliple with statements, and even inside only one with statement it is problematic. I would like to eventually propose deprecating `with`, similar to how Javascript deprecated their own with keyword for similar reasons. Actually it looks like [someone has beat me to it](https://github.com/fogti/rfcs/blob/no-nested-with/rfcs/0120-no-nested-with.md).
2. Highly dynamic fields, such as packages that accept their version number as an argument, and then interpolate it into a string are difficult to analyze.

### Action Item 2.4.2: Evaluation as Analysis

The try-to-evaluate functionality of nix is somewhat limited and difficult to use. For example, back when I first started using `nix-env` queries to build a search index, there were certain packages on certain nixpkgs commits that fail on darwin, causing the entire query to fail, meaning no data about any packages after that are returned. Instead there would need to be 80,000 individual queries just to make sure that failures of one package didn't make it impossible to get information about other packages.

More recently I've attempted to write an expression for recursively exploring packages, to drill down into those attributes. However there is a similar issue, packages fail to evaluate, some failures cannot be caught, so I had make a fork and edit out all the cases that would throw uncatchable errors. Having a mode for exploring nixpkgs that allows for everything to be caught would be quite helpful.

Another aspect is that because of the lazy evaluation try-eval often needs to be combined with `deepSeq` which [often doesn't work for getting around the problem](https://github.com/NixOS/nix/issues/7816#issuecomment-1475394209). As I learned recently, there is a makeshift work around specifically for derivations `recurseForDerivations` which I'll be checking out next time I'm working on this task.

Evaluation is more comprehensive since it accounts for dynamic attribtues, but this can also cause problems when evaulating packages for non-supported systems. For example, trying to get the version number of a cuda package on a non-cuda machine.

I worked a [bit on a propsal](https://github.com/NixOS/rfcs/pull/123#issuecomment-1109000498) for flakes to have a `meta` or `static` tag that was evaluatable on every machine. But later settled that the flake.lock format would be better suited for storing indexable data.

## Action Item 3: Version Publications

Those things above are mostly just working on package discovery, even without versions, but for versions, compatibility checks etc, final action is working on a system of simulaniously distributed and centralized packages based of [this](https://discourse.nixos.org/t/nixpkgss-current-development-workflow-is-not-sustainable/18741/89?u=jeff-hykin). Where packages can be published and added to a registry independent of whether or not they are integrated into nixpkgs. This will require a server with authentication listening for publish commands, as well as its own search system. I can't say I'm close, but I have been writing code for this for a couple years now.

In terms of actionable steps, getting flakes nailed down will be extremely helpful for this case. Both with the flake-lock being great equivlent to something similar to a package.json, and with the `inputs` more easily allowing pulling in code from sources other than nixpkgs.

## TLDR

There aren't many messages, exciting demos/changes, but a lot of actions have been done and are worth doing towards solving this issue. I might complain a lot, but its because I want nixpkgs to be all it can be instead of what it is.
