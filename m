From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pkgs is a mess
Date: Thu, 24 Dec 2020 15:57:35 +0000
Message-ID: <107539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107539
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## The mess

There are a ton of packages which is fine of course (that's what it's for) but there are also a lot of things that aren't packages. Most notably:

* Package subsets (i.e. pythonPackages, haskellPackages)
* Functions (i.e. pkgs.runCommand)
* Function subsets
* Old, broken stuff that doesn't even eval (not even with tryEval in some extreme cases :/)

Keeping track of package subsets has already caused a few headaches (see https://github.com/NixOS/nixpkgs/issues/102508) and this also just doesn't feel right. We have the power to be declarative and neat thanks to our functional idioms, we can do better.

## Fixing it

I was thinking of pulling subsets out of all-packages, into a new attrset and then "overlaying" it back on top of pkgs to get the same pkgs set we have right now (plus maybe a "subsets" attribute).  
Functions should probably get the same treatment or maybe even moved to `lib`.

## Some things I'd like

I'd like to get rid of `pkgs.AAAAAASomeThingsFailToEvaluate`. Everything under `pkgs` should at least eval so far to be type-checkable. Completely broken or highly experimental stuff belongs elsewhere IMO.

cc @garbas

---
GitHub: https://github.com/NixOS/nixpkgs/issues/107539
