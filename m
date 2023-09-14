From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Documentation: mkDerivation buildInputs and other depency attributes
Date: Thu, 14 Sep 2023 22:02:52 +0000
Message-ID: <255190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255190
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

Related to  #18678 this is specifically about the [dependencies section](https://nixos.org/manual/nixpkgs/stable/#ssec-stdenv-dependencies-reference). It is, IMO, extremely difficult to read. I'm 2 years into nix and still have no idea when to use `buildInputs` vs `nativeBuildInputs` vs `propagatedBuildInputs`.
There is an entire section with formulas, which would do well in computer science paper or thesis, but not in a manual.

![image](https://github.com/NixOS/nixpkgs/assets/2829538/cd41af53-c108-48e2-8f45-5e25a568f3a5)

There is also a table that could nearly be helpful to the common reader but after reading it multiple times, I'm no smarter than I was when I started.

![image](https://github.com/NixOS/nixpkgs/assets/2829538/17185b49-8081-4adb-9708-067b7622cb74)

Next are the sections for each attribute (buildInputs, nativeBuildInputs, depsBuildBuild, etc.). They are worded so similarly that I feel like I should be diffing sentences to find out what changed in the copy pasted text.

![image](https://github.com/NixOS/nixpkgs/assets/2829538/9411f0e7-1bcf-46f7-b9ef-305a66b9578c)

## Proposal

1. Remove formulas from the description - they do well in code, not documentation (IMO). Use a hyperlink to a code file if needed
2. This probably is very handy for a graph, an illustration or some other manner of making an example visual
3. On the previous point: use examples

The entire concept seems to hinge on this line

> Dependencies can be broken down along three axes: their host and target platforms relative to the new derivation’s, and whether they are propagated."

1. What is a derivation's host platform?
2. What is a derivation's target platform?
3. What does propagation mean?

Answer each of these questions.

As for the table, don't start using numbers that require us to remember what numbers stand for. You don't do that in code.
```
 -1 = build
0 = host
1 = target
```
is not a thing

## Checklist

- [x] checked [latest Nixpkgs manual] \([source][nixpkgs-source]) and [latest NixOS manual] \([source][nixos-source])
- [x] checked [open documentation issues] for possible duplicates
- [x] checked [open documentation pull requests] for possible solutions

[latest Nixpkgs manual]: https://nixos.org/manual/nixpkgs/unstable/
[latest NixOS manual]: https://nixos.org/manual/nixos/unstable/
[nixpkgs-source]: https://github.com/NixOS/nixpkgs/tree/master/doc
[nixos-source]: https://github.com/NixOS/nixpkgs/tree/master/nixos/doc/manual
[open documentation issues]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+label%3A%229.needs%3A+documentation%22
[open documentation pull requests]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+documentation%22%2C%226.topic%3A+documentation%22

---
GitHub: https://github.com/NixOS/nixpkgs/issues/255190
