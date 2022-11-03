From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bb: fix build on aarch64-darwin
Date: Thu, 03 Nov 2022 11:11:58 +0000
Message-ID: <199282.rc1012765650@nixpkgs.nixlore.dev>
In-Reply-To: <199282.rc1012672809@nixpkgs.nixlore.dev>
References: <199282@nixpkgs.nixlore.dev> <199282.rc1012672809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199282#discussion_r1012765650
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bb/default.nix b/pkgs/applications/misc/bb/default.nix
> @@ -18,10 +18,13 @@ stdenv.mkDerivation rec {
>      sed -i -e '/^#include <malloc.h>$/d' *.c
>    '';
> 
> +  NIX_CFLAGS_COMPILE = lib.optionalString (stdenv.isDarwin && stdenv.isAarch64)
> +    "-D__STRICT_ANSI__";

Added comment.
