From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grpc: fix build on aarch64
Date: Sat, 20 Nov 2021 17:36:29 +0000
Message-ID: <146720.rc753696585@nixpkgs.nixlore.dev>
In-Reply-To: <146720.patch.df03e376fb24@nixpkgs.nixlore.dev>
References: <146720@nixpkgs.nixlore.dev> <146720.patch.df03e376fb24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146720#discussion_r753696585
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/grpc/default.nix b/pkgs/development/libraries/grpc/default.nix
> @@ -81,7 +81,8 @@ stdenv.mkDerivation rec {
>      export LD_LIBRARY_PATH=$(pwd)''${LD_LIBRARY_PATH:+:}$LD_LIBRARY_PATH
>    '';
>  
> -  NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang "-Wno-error=unknown-warning-option";
> +  NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang "-Wno-error=unknown-warning-option"

How about we remove Werror from the build system?
