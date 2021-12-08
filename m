From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sm64ex: unstable-2020-10-09 -> unstable-2021-11-30
Date: Wed, 08 Dec 2021 03:10:59 +0000
Message-ID: <149505.rc764517472@nixpkgs.nixlore.dev>
In-Reply-To: <149505.patch.2a455ce212e6@nixpkgs.nixlore.dev>
References: <149505@nixpkgs.nixlore.dev> <149505.patch.2a455ce212e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149505#discussion_r764517472
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/sm64ex/default.nix b/pkgs/games/sm64ex/default.nix
> @@ -53,6 +53,8 @@ stdenv.mkDerivation rec {
>      cp build/${region}_pc/sm64.${region}.f3dex2e $out/bin/sm64ex
>    '';
>  
> +  enableParallelBuilding = true;

Makes the build significantly faster on multi-core systems (specially important for a derivation that is never cached on Hydra).
