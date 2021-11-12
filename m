From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bespokesynth: possible license violation in the derivation
Date: Fri, 12 Nov 2021 10:17:29 +0000
Message-ID: <145607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145607
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It has been reported in the inofficial community discord, that the derivation might cause an access violation by using and redistributing files that it is not allowed to.

https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/audio/bespokesynth/default.nix#L39-L48

It seems as if that file is used to compile a VST2 plugin, which is not allowed by the rights owner for the VST2 SDK as it seems:

https://developer.steinberg.help/pages/viewpage.action?pageId=9797948#Whichfilesfallunderwhichlicense?-What%C2%B4saboutVST2?

This page claims, that it is only allowed to distribute the binary form of a plugin if the distributor has written permission older than October 2018.

I therefore propose to build the package without VST support or mark it as unfree, then the "distribution" problem is not nixpkgs anymore.

It might also make sense to remove affected artifacts from hydra/binary cache to ensure that we can not made responsible for "redistribution"

### Notify maintainers

@astro

Also @edolstra and @grahamc as those names often appear as beeing legally responsible for the nix ecosystem

---
GitHub: https://github.com/NixOS/nixpkgs/issues/145607
