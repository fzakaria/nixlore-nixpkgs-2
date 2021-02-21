From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ammonite: need to build from git sources
Date: Sun, 21 Feb 2021 15:53:36 +0000
Message-ID: <113923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113923
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Checklist

`pkgs.ammonite` uses binary distribution, which is problematic:

1. binary distributions are released not often and lag behind Scala progress. Both `pkgs.ammonite_2_12` and `pkgs.ammonite_2_13` use older Scala than ones in `pkgs.scala_2_12` and `pkgs.scala_2_13`
2. the sources needs patches for nix ("/usr/bin/tput" -> "${ncurses}/bin/tput", etc): https://github.com/lihaoyi/Ammonite/blob/4bd225eb73802285ff4c77056594c196d1685c5e/terminal/src/main/scala/ammonite/terminal/Utils.scala#L89-L99
3. There is unrealized yet `ammonite` for Scala 3 (https://github.com/lihaoyi/Ammonite/pull/1150), which would be easier to pack having in `nixpkgs` established procedure of building `ammonite` from git sources

###### Project name
`nix search` name: ammonite

current version:
desired version:

###### Notify maintainers
maintainers: @NeQuissimus

###### Note for maintainers

Please tag this issue in your PR.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/113923
