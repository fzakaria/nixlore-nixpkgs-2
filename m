From: "brendon-boldt" <brendon-boldt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Examples in NixOS options manual do not escape attribute names
Date: Tue, 11 Oct 2022 19:06:00 +0000
Message-ID: <195562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195562
X-GitHub-Login: brendon-boldt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

Attribute sets in the manual's examples do not properly escape keys when are, for example, paths.  For the "Example" for an option, we see `{ /home/user = "foo"; }` which is invalid Nix code instead of `{ "/home/user" = "foo"; }` which is valid Nix code.  This happens when the Nix options get `builtins.toJSON` run on them during the manual generation.  In the wild, look at `/mnt/btr_pool` in the example of [this option](https://nixos.org/manual/nixos/stable/options.html#opt-services.btrbk.instances._name_.settings).  Maybe the general opinion on this is, "obviously attrset keys can't be paths", but it tripped me up for a few minutes as a newcomer, and I think it could be a nice quality of life improvement.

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

## Proposal

Changing `toJSON` in Nix seems inappropriate, so maybe I could open a PR with a Nix function which escapes the problem attributes, but that might have performance issues.  I am open to suggestions (or just marking it as "won't fix").

---
GitHub: https://github.com/NixOS/nixpkgs/issues/195562
