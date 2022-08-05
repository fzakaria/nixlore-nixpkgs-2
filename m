From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: "Option definition" is confusing
Date: Fri, 05 Aug 2022 11:22:39 +0000
Message-ID: <185234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185234
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Goal of this issue

Discuss terminology, trying to find an accurate vocabulary for the module system with the goal of improving the documentation and hopefully renaming some terms so that we don't have to rely on the words definition and declaration, which are too close in natural language.

### Describe the problem

The module system uses two very similar terms to describe very different concepts:
 - declaration, for the things in `options`
 - definition, for the things in `config` (and `default` and `example`).

Outside the context of the module system, `definition` is defined by Merriam-Webster as, among similar meanings:
 - a statement expressing the essential nature of something
 - an act of determining

The first meaning only applies to `options`, whereas only the second one applies to both.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Be a novice
2. Use the module system
3. Be confused by the documentation

### Expected behavior

Use clear non-overlapping terminology that doesn't stretch the meaning of non-technical words.

I suggest changing the documentation and error messages to use the term "value" or "option value" where possible. This refers in a correct manner to the relation between types and values.

It is unfortunate that options are declared using _Nix language values_, specifically those returned by `mkOption`. However, the term is seems consistent with the `options` _module argument_, which contains representations of options that include a `value` attribute.
Though here, the `value` refers to the final, merged value, as opposed to the individual "config values" that constitute the final "option value".

### Additional context

The module system does not have dedicated user documentation. It has not been exclusively a NixOS component for a long time, and arguably never, by being in `lib` rather than in `nixos`.
Do we have an issue for that?
Closest issue I've found:
 - https://github.com/NixOS/nixpkgs/issues/132419

### Notify maintainers

@fricklerhandwerk @infinisil

---
GitHub: https://github.com/NixOS/nixpkgs/issues/185234
