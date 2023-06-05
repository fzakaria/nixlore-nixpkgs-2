From: "pmarreck" <pmarreck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Documentation: Disambiguation of various Bash versions
Date: Mon, 05 Jun 2023 15:49:50 +0000
Message-ID: <236105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236105
X-GitHub-Login: pmarreck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

I was recently trying to set up a Nix-dependent Bash script with various sub-dependencies declaratively asserted, and I accidentally specified the `bash` module instead of the `bashInteractive` module. This violates POLS for the vast majority of end-users (for pretty much every other package manager in every other distro, `bash` is the expected interactive variant), but since it's likely too late/too painful to designate `bash` the interactive one in Nix and, say, `bashNoninteractive` the non-interactive one, and since there is also now a `bashInteractiveFHS` variant, I thought it best to just add more documentation for now to the different variants to disambiguate this for Nix-inexperienced users.

Based on tickets like these examples, this misunderstanding seems to be the source of recurring problems:
https://github.com/NixOS/nixpkgs/issues/59209
https://github.com/NixOS/nixpkgs/issues/29960
https://github.com/NixOS/nixpkgs/issues/27126

## Proposal

Alter the documentation logic to account for all 3 variants and document as appropriate: `bash`, `bashInteractive` and `bashInteractiveFHS`.

I actually have the changes ready to go, I just have to figure out what branch to create the PR against as this is my first commit to Nix! The diff/patch looks like this: https://gist.github.com/pmarreck/4b69128c440545c51c47556b64416541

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
GitHub: https://github.com/NixOS/nixpkgs/issues/236105
