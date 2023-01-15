From: "robryk" <robryk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: It's hard to tell what udev rules are in force and why
Date: Sun, 15 Jan 2023 21:55:46 +0000
Message-ID: <210992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210992
X-GitHub-Login: robryk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

Figuring out what udev rules are in effect is nontrivial, and I still don't understand the exact mechanism.

Obviously all rules that end up being installed into `/etc/udev/rules.d` are in effect. The unexpected thing is that it seems that rules from the systemd package also take effect, even though they are not there (e.g. [50-udev-defaults.rules](https://cgit.freedesktop.org/systemd/systemd/tree/rules/50-udev-default.rules)). I don't really know what mechanism causes them to take effect (I'm guessing they are found by some search relative to systemd-udevd's location).

I think we should make it clear (maybe somewhere in https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/hardware/udev.nix) what is the total set of rules that will be considered (incl. their priorities), and should consider making it possible to override all of them.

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

Consider whether we want those default rules to be overridable.

If so, make them and document their existence next to the configuration that allows one to override them.

If not, document their existence probably somewhere close to documentation of ways to add more rules.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/210992
