From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Ocaml spacetime support
Date: Wed, 12 Aug 2020 14:03:33 +0000
Message-ID: <93347.rc469283802@nixpkgs.nixlore.dev>
In-Reply-To: <93347.patch.bddabe58fe12@nixpkgs.nixlore.dev>
References: <93347@nixpkgs.nixlore.dev> <93347.patch.bddabe58fe12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93347#discussion_r469283802
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ocaml/generic.nix b/pkgs/development/compilers/ocaml/generic.nix
> @@ -10,15 +10,17 @@ let
> [...]
>  , flambdaSupport ? false
> +, spaceTimeSupport ? false
>  }:
>  
>  assert useX11 -> !stdenv.isAarch32 && !stdenv.isMips;
>  assert aflSupport -> stdenv.lib.versionAtLeast version "4.05";
>  assert flambdaSupport -> stdenv.lib.versionAtLeast version "4.03";
> +assert spaceTimeSupport -> stdenv.lib.versionAtLeast version "4.04";

Both other “xxSupport” options change the name of the derivation. Should “spaceTime” somehow appear in the compiler name when enabled?
