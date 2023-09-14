From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Documentation: don't start intro with nix-env (and a framework for (re)ordering the Nixpkgs manual?)
Date: Thu, 14 Sep 2023 15:45:28 +0000
Message-ID: <255137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255137
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

@MagicRB set out to reduce the manual's reliance on `nix-env` in the first chapter, "Using Nixpkgs" / "Global configuration".
We want to mention and link common alternatives and continue the text with `nix-build` instead of `nix-env`.

However, due to the structure we got side tracked a bit by how the manual should be ordered.

- For readers, the Nixpkgs manual is all over the place, with hardly any introduction.
- For doc authors it's hard to know what level of understanding can be assumed at any point in the manual, especially early on.

This is somewhat expected for reference documentation, but @magicrb and I believe that improvements can be made nonetheless.

Specifically, reference documentation _can_ be presented in any order with references back and forth. So while the order of reference documentation is not essential, we should use this freedom to reorder documentation to our and our readers' advantage.

## Proposal

Reorder the Nixpkgs manual such that information relating to simple tasks is presented first.

Concretely, we can keep in mind a sort of narrative that determines in which order the reference documentation appears.

1. What is Nixpkgs (rename Preface to Introduction?)
2. **How do I use Nixpkgs**? (original focus of this issue)
   - command line or via file?
   - pure or via dotfiles?
   - examples mostly with `nix-build`
4. Having run into some issue, how can I configure Nixpkgs?
5. As configuration was not an option, how do I make a change? write Nixpkgs flavored expressions, etc
6. Contributing

Side note: `lib` doesn't fit this story, and that's because it's a separate component anyway. We can insert it arbitrarily or give it its own manual, because it is a separate component.

## Checklist

- [ ] checked [latest Nixpkgs manual] \([source][nixpkgs-source]) and [latest NixOS manual] \([source][nixos-source])
- [ ] checked [open documentation issues] for possible duplicates
- [ ] checked [open documentation pull requests] for possible solutions

[latest Nixpkgs manual]: https://nixos.org/manual/nixpkgs/unstable/
[latest NixOS manual]: https://nixos.org/manual/nixos/unstable/
[nixpkgs-source]: https://github.com/NixOS/nixpkgs/tree/master/doc
[nixos-source]: https://github.com/NixOS/nixpkgs/tree/master/nixos/doc/manual
[open documentation issues]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+label%3A%229.needs%3A+documentation%22
[open documentation pull requests]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+documentation%22%2C%226.topic%3A+documentation%22

---
GitHub: https://github.com/NixOS/nixpkgs/issues/255137
