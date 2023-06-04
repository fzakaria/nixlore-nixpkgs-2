From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Documentation: thousands of packages don't have a description
Date: Sun, 04 Jun 2023 13:33:39 +0000
Message-ID: <235932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235932
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

When installing packages, it can be quite important to know which one to select. In order to do so, knowing what the package is and where it comes from is very helpful. As of right now (2023-06-04), 22.11 has 39365 packages without a description (and often no homepage either).

The list can be generated with
```sh
nix-shell -p jq
# Generate list of packages
nix-env --json -f "<nixpkgs>" --arg config "import <nixpkgs/pkgs/top-level/packages-config.nix>" -qa --meta > packages.json
# Filter those without a description in the meta
jq 'keys[] as $k | select(.[$k].meta.description|not) | $k ' packages.json > packages_without_descriptions.lst
```
## Proposal

Amend all packages to add a description (and possibly a homepage too).
Additionally, add a check to reject new packages without a description and homepage.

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
GitHub: https://github.com/NixOS/nixpkgs/issues/235932
