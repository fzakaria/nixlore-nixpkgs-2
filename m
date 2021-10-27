From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] RFC: stdenv: enable parallel builds by default in make-derivation.nix
Date: Wed, 27 Oct 2021 12:45:14 +0000
Message-ID: <142904.rc737427283@nixpkgs.nixlore.dev>
In-Reply-To: <142904.patch.a5cef9f1d25d@nixpkgs.nixlore.dev>
References: <142904@nixpkgs.nixlore.dev> <142904.patch.a5cef9f1d25d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142904#discussion_r737427283
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -310,7 +312,8 @@ else let
>            llvm-config = 'llvm-config-native'
>          '';
>        in [ "--cross-file=${crossFile}" ] ++ mesonFlags;
> -    } // lib.optionalAttrs (attrs.enableParallelBuilding or false) {
> +    } // lib.optionalAttrs enableParallelBuilding {

I think you can use `or true` instead.
