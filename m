From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/45] haskellPackages: update stackage and hackage
Date: Sat, 01 Apr 2023 12:10:05 +0000
Message-ID: <223827.c1492953363@nixpkgs.nixlore.dev>
In-Reply-To: <223827@nixpkgs.nixlore.dev>
References: <223827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223827#issuecomment-1492953363
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay everyone, let’s fix hls 1.10.

I am a big fan of what sterni did with the cabal overrides inherit trick in https://github.com/NixOS/nixpkgs/blob/b1581c36189e5063163acb24822ed8a343bf6a8f/pkgs/development/haskell-modules/configuration-common.nix#L41-L101, so if we need complicated overrides I would like to transition hls to use that trick. I guess I will go ahead and refactor the override in the -nix.nix that way. Also I would like to duplicate less work between ghc versions and work more with versionAtLeast in the common.nix

Besides that I suggest we coordinate a bit with fixing the builds:
- [x] 8.10
- [x] 9.0
- [x] 9.2 (default)
- [x] 9.4
- [x] 9.6

Maybe if you work on a version drop a line in #haskell:nixos.org so everyone knows and we can potentially split efforts.

/cc @ncfavier because you were so helpful last time
