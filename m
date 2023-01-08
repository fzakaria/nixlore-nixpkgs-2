From: "abhillman" <abhillman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Request: Document "Hacking" in CONTRIBUTING.md
Date: Sun, 08 Jan 2023 06:53:11 +0000
Message-ID: <209635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209635
X-GitHub-Login: abhillman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

When I hack on nixpkgs, I do the following -- for which there must be something much better:
```diff
--- a/pkgs/development/ocaml-modules/expat/default.nix
+++ b/pkgs/development/ocaml-modules/expat/default.nix
@@ -1,4 +1,5 @@
-{ stdenv, lib, fetchFromGitHub, expat, ocaml, findlib, ounit }:
+with import <nixpkgs> {};
+# { stdenv, lib, fetchFromGitHub, expat, ocaml, findlib, ounit }:
```
so that I can run things like `nix-build` against a given package.

Another way is to do something like `nix-shell default.nix --arg stdenv '(import <nixpkgs> {}).stdenv ...`, but this is pretty cumbersome.

## Checklist

I did try my best here, though each are quite long of course --

- [x] checked latest Nixpkgs manual
- [x] checked open documentation issues for possible duplicates
- [x] checked open documentation pull requests for possible solutions

## Proposal

Add a blurb about how to best hack on a given package in `CONTRIBUTING.md`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/209635
