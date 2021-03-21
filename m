From: "cyntheticfox" <cyntheticfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Discrepency Between Node Application Package Level
Date: Sun, 21 Mar 2021 21:44:14 +0000
Message-ID: <117146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117146
X-GitHub-Login: cyntheticfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Original: https://discourse.nixos.org/t/wheres-the-nodejs-apps/12064/10?u=gh0st

After a few hours of searching, I've found that the `nodePackages` attribute set is marked as `dontRecurseIntoAttrs` in the `all-packages.nix` file, and likely has been since 8f86439f75831244aeb0dab685929e2c0f598bf2 of #56105. 

Referring to the [node documentation](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/node.section.md), these packages are meant to be end-user software packages, such as command-line utilities.

There are some packages such as joplin that are top-level, but are from `nodePackages`, while there are others such as `prettier` that are only in `nodePackages`.

One way or another, it should really be consistent, with all of these applications available at the top level with `nodePackages` as a hidden attribute set, or they should remain under the attribute set, with the `nodePackages` attribute set having the `dontRecurseIntoAttrs` function removed from it.

Shoutouts to @bobvanderlinden and @Pacman99 for helping me find this

---
GitHub: https://github.com/NixOS/nixpkgs/issues/117146
