From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Documentation: NetworkManager module pulls plugins, whilst default documentation does not describe that
Date: Sat, 18 Feb 2023 13:14:39 +0000
Message-ID: <216952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216952
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem
I am not 100% sure if its a implementation issue or a wrong documentation.

If someone peeks for the network manager module and checks for the plugins its documented, that there are[ no extra plugins installed](https://github.com/NixOS/nixpkgs/blob/de5448dab588ad41aef40f8c7c0c230981656698/nixos/modules/services/networking/networkmanager.nix#L220).
But in fact the module [pulls 7 vpn plugins as default](https://github.com/NixOS/nixpkgs/blob/nixos-22.11/nixos/modules/services/networking/networkmanager.nix#L500-L507).

I assume either the documentation is wrong, or there is a module option missing, that gates the installation of those vpn plugins.
If one does check the commit that introduced the code it leads to #164531, which does give me the impression that its "just" wrong documentation

## Proposal

Either change the documentation to make it clear that there are 7 plugins installed or change the implementation that there is no plugin installed as default and users have to enable vpn plugins.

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
GitHub: https://github.com/NixOS/nixpkgs/issues/216952
