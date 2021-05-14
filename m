From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python2: only pass -msse2 on x86_64-darwin, not any darwin
Date: Fri, 14 May 2021 16:16:33 +0000
Message-ID: <122941.rc632641892@nixpkgs.nixlore.dev>
In-Reply-To: <122941.rc632333967@nixpkgs.nixlore.dev>
References: <122941@nixpkgs.nixlore.dev> <122941.rc632333967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122941#discussion_r632641892
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/2.7/default.nix b/pkgs/development/interpreters/python/cpython/2.7/default.nix
> @@ -258,7 +258,7 @@ in with passthru; stdenv.mkDerivation ({
>      LDFLAGS = lib.optionalString (!stdenv.isDarwin) "-lgcc_s";
>      inherit (mkPaths buildInputs) C_INCLUDE_PATH LIBRARY_PATH;
>  
> -    NIX_CFLAGS_COMPILE = optionalString stdenv.isDarwin "-msse2"
> +    NIX_CFLAGS_COMPILE = optionalString (stdenv.isDarwin && stdenv.isx86_64) "-msse2"

Amended, but with `targetPlatform` instead of `hostPlatform` (I think that's right).
