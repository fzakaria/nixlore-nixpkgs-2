From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Support Android 29 in cross-compilation
Date: Thu, 13 Aug 2020 06:10:34 +0000
Message-ID: <95309.rc469717921@nixpkgs.nixlore.dev>
In-Reply-To: <95309.patch.c5617381bcfe@nixpkgs.nixlore.dev>
References: <95309@nixpkgs.nixlore.dev> <95309.patch.c5617381bcfe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95309#discussion_r469717921
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/8.8.4.nix b/pkgs/development/compilers/ghc/8.8.4.nix
> @@ -63,7 +63,7 @@ let
>      DYNAMIC_GHC_PROGRAMS = ${if enableShared then "YES" else "NO"}
>      INTEGER_LIBRARY = ${if enableIntegerSimple then "integer-simple" else "integer-gmp"}
>    '' + stdenv.lib.optionalString (targetPlatform != hostPlatform) ''
> -    Stage1Only = ${if targetPlatform.system == hostPlatform.system then "NO" else "YES"}
> +    Stage1Only = ${if (targetPlatform.system == hostPlatform.system && !targetPlatform.isiOS) then "NO" else "YES"}

Would you be able to put a comment on this line (and in the other files)?  It is not immediately obvious to me why we need this `if` statement here.
