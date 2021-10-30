From: "WillPower3309" <WillPower3309@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Standardization & Documentation of Package Compilation Options
Date: Sat, 30 Oct 2021 16:16:20 +0000
Message-ID: <143860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143860
X-GitHub-Login: WillPower3309
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

As it stands right now, the nix package compilation options are not consistent, and not always clear. An example of the consistency issue is in compiling a package with x11. We currently have `x11Support` as well as `withX`. Gtk takes this to the next level, with packages using any variation of: `withGtk` `gtkSupport` `withGtk2` `gtk2Support` `withGtk3` `gtk3Support` `gtk2` `gtk3` (although granted some of these are gtk2 vs gtk3 options, point being that they could all be encompassed with either `gtk2` or `gtk3`).

This change is one that is needed in order to not only improve the life of users managing packages and using overlays, but also one that is needed as a prerequisite to many other changes that are currently wanted for nix. With standardization of package compilation options, the [`nix query-options`](https://gist.github.com/edolstra/efcadfd240c2d8906348#nix-query-options) command could be worked on, and discoverability of these options would become incredibly simple, and make writing overlays that override any of these options a breeze. The current system of needing to investigate the package source in `nixpkgs` to find which options are available is incredibly inefficient, and standardizing these options is a great first step in addressing this problem.

As linked above, the `nix query-options` command could also provide a brief description of what the package compilation options do, so if this issue is worked on with the intention of working on that command in the future, we will need to incorporate a sort of compilation option system that defines all of the options commonly available to packages and a description of those options, which individual packages would then reference. This would somewhat resemble gentoo's [use flag index](https://www.gentoo.org/support/use-flags/), and could have an accompanying nix wiki page.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/143860
