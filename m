From: "calbrecht" <calbrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] intel-compute-runtime: 21.42.21270 -> 22.17.23034
Date: Thu, 05 May 2022 21:57:40 +0000
Message-ID: <171656.rc866344777@nixpkgs.nixlore.dev>
In-Reply-To: <171656.patch.4b227488a13f@nixpkgs.nixlore.dev>
References: <171656@nixpkgs.nixlore.dev> <171656.patch.4b227488a13f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171656#discussion_r866344777
X-GitHub-Login: calbrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/intel-graphics-compiler/default.nix b/pkgs/development/compilers/intel-graphics-compiler/default.nix
> @@ -52,6 +54,21 @@ stdenv.mkDerivation rec {
>    # https://github.com/intel/intel-graphics-compiler/issues/98
>    doCheck = false;
>  
> +  patchPhase = ''

Would you mind changing this to `prePatch` or `postPatch`? With my changes i was able to do `nix develop nixpkgs#intel-graphics-compiler` and run `unpackPhase && cd source && patchPhase` which seems not possible when `$patchPhase` is set like so.

The majority of pkgs seem to write this into `postPatch` ~ 3K, vs. ~300 in `prePatch` and ~300 occurences of `patchPhase` in NixOS/nixpkgs.
