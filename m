From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firebird: 2.5.7 -> 2.5.9, init 3.0.7, init 4.0.0-rc1
Date: Sat, 15 May 2021 03:53:29 +0000
Message-ID: <121546.rc632890523@nixpkgs.nixlore.dev>
In-Reply-To: <121546.patch.e33dfd47afd8@nixpkgs.nixlore.dev>
References: <121546@nixpkgs.nixlore.dev> <121546.patch.e33dfd47afd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121546#discussion_r632890523
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18638,8 +18638,9 @@ in
>  
>    fingerd_bsd = callPackage ../servers/fingerd/bsd-fingerd { };
>  
> -  firebird = callPackage ../servers/firebird { icu = null; /*stdenv = gcc5Stdenv;*/ };
> -  firebirdSuper = firebird.override { icu = icu58; superServer = true; /*stdenv = gcc5Stdenv;*/ };
> +  inherit (callPackages ../servers/firebird { }) firebird_4 firebird_3 firebird_2_5;
> +  firebird = firebird_3;
> +  firebirdSuper = firebird.override { superServer = true; };

Does this attribute even evaluate? The `override` is available for the value of `(callPackage /* ... */)`, but not `(callPackage /* ... */).foo`
