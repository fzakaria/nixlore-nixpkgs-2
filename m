From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] tests.stdenv.hooks: add more tests
Date: Mon, 12 Dec 2022 19:39:05 +0000
Message-ID: <205623.rc1046306298@nixpkgs.nixlore.dev>
In-Reply-To: <205623.rc1045640572@nixpkgs.nixlore.dev>
References: <205623@nixpkgs.nixlore.dev> <205623.rc1045640572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205623#discussion_r1046306298
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/oniguruma/default.nix b/pkgs/development/libraries/oniguruma/default.nix
> @@ -1,24 +1,27 @@
> -{ lib, stdenv, fetchFromGitHub, autoreconfHook }:
> +{ lib, stdenv, fetchurl, autoreconfHook }:
> +
> +# Note: do not use fetchpatch or fetchFromGitHub to keep this package available in __bootPackages

> I would rather lift the tests one lever higher than limiting fetchpatch and so on in more packages.

that would increase the feedback loop(i think thats what it's called?) by a lot because gcc would need to be built
