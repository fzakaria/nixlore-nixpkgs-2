From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bio-bigfile: init 1.07
Date: Wed, 05 Jul 2023 12:37:56 +0000
Message-ID: <186462.rc1253046100@nixpkgs.nixlore.dev>
In-Reply-To: <186462.patch.2b2c6f4c287c@nixpkgs.nixlore.dev>
References: <186462@nixpkgs.nixlore.dev> <186462.patch.2b2c6f4c287c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186462#discussion_r1253046100
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/kent/default.nix b/pkgs/applications/science/biology/kent/default.nix
> @@ -67,15 +71,13 @@ stdenv.mkDerivation rec {
> [...]
> -    runHook postInstall
> +    mkdir -p $out/bin
> +    mkdir -p $out/lib
> +    mkdir -p $out/inc
> +    cp $NIX_BUILD_TOP/lib/jkOwnLib.a $out/lib
> +    cp $NIX_BUILD_TOP/lib/jkweb.a $out/lib
> +    cp $NIX_BUILD_TOP/bin/x86_64/* $out/bin
> +    cp -r $NIX_BUILD_TOP/inc/* $out/inc/

Please use relative paths
