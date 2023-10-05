From: "henrik-ch" <henrik-ch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Documentation: use of final: prev: vs self: super:
Date: Thu, 05 Oct 2023 18:30:02 +0000
Message-ID: <259237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259237
X-GitHub-Login: henrik-ch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

As mentioned in https://github.com/tazjin/nix-1p at the bottom:

"See the Nix manual sections [on overrides](https://nixos.org/manual/nixpkgs/stable/#chap-overrides) and [on overlays](https://nixos.org/manual/nixpkgs/stable/#chap-overlays) for more details (note: the convention has moved away from using self in favor of final, and prev instead of super, but the documentation has not been updated to reflect this)."

## Proposal

If we generate a local copy of the manual with wget
```wget -p -k https://nixos.org/manual/nixpkgs/stable/```
 and count occurences of "self: super:" we get:
```
$ grep -n "self: super:" index.html
565:self: super:
610:self: super:
630:self: super:
662:self: super:
684:import pkgs.path { overlays = [ (self: super: {
4755:self: super:
4762:  self: super: super.prefer-remote-fetch self super
6107:self: super:
8949:  elixir_1_13_1_overlay = (self: super: {
9610:  dhallOverlay = self: super: {
9614:  overlay = self: super: {
9678:  dhallOverrides = self: super: {
9865:  dhallOverrides = self: super: {
9873:  dhallOverrides = self: super: {
9881:  dhallOverrides = self: super: {
11395:self: super: {
12106:  sbcl' = sbcl.withOverrides (self: super: {
12129:  sbcl' = sbcl.withOverrides (self: super: {
12187:        <code class="literal">packageOverrides</code>: Package overrides config (Default: <code class="literal">(self: super: {})</code>)
13303:self: super: {
13986:    packageOverrides = self: super: {
14232:    packageOverrides = self: super: {
14250:    packageOverrides = self: super: {
14266:  newpkgs = import pkgs.path { overlays = [ (self: super: {
14432:    overrides = self: super: {
14439:self: super: {
14807:      (self: super: {
16083:self: super: { dlib = super.dlib.override { avxSupport = false; }; }
16247:overrides = self: super: rec {
16572:  customMods = self: super: lib.recursiveUpdate super {
```
on the other hand, we get some but fewer occurences of "final: prev:"
```
$ grep -n "final: prev:" index.html
8782:    overrides = (final: prev: {
9386:  cudaPackages = cudaPackages_11_5.overrideScope' (final: prev: {
11318:  (final: prev:
11332:  (final: prev:
12241:final: prev:
13105:  packageOverrides = final: prev: {
14456:final: prev: {
```
The suggestion to fix this is to make a PR to make this consistent across all of the nixpkgs manual.

## Checklist

- [X] checked [latest Nixpkgs manual] \([source][nixpkgs-source])
- [X] checked [open documentation issues] for possible duplicates
- [X] checked [open documentation pull requests] for possible solutions

[latest Nixpkgs manual]: https://nixos.org/manual/nixpkgs/unstable/
[latest NixOS manual]: https://nixos.org/manual/nixos/unstable/
[nixpkgs-source]: https://github.com/NixOS/nixpkgs/tree/master/doc
[nixos-source]: https://github.com/NixOS/nixpkgs/tree/master/nixos/doc/manual
[open documentation issues]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+label%3A%229.needs%3A+documentation%22
[open documentation pull requests]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+documentation%22%2C%226.topic%3A+documentation%22

---
GitHub: https://github.com/NixOS/nixpkgs/issues/259237
