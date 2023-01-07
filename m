From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nova-filters: migrate to scons; sconsPackages.scons_3_0_1: drop
Date: Sat, 07 Jan 2023 12:52:54 +0000
Message-ID: <209470.rc1064000813@nixpkgs.nixlore.dev>
In-Reply-To: <209470.patch.e8908bccf1db@nixpkgs.nixlore.dev>
References: <209470@nixpkgs.nixlore.dev> <209470.patch.e8908bccf1db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209470#discussion_r1064000813
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/scons/default.nix b/pkgs/development/tools/build-managers/scons/default.nix
> @@ -5,10 +5,7 @@ let
>      python = python3;
>    };
>  in {
> -  scons_3_0_1 = (mkScons {
> -    version = "3.0.1";
> -    sha256 = "0wzid419mlwqw9llrg8gsx4nkzhqy16m4m40r0xnh6cwscw5wir4";
> -  }).override { python = python2; };
> +  scons_3_0_1 = throw "scons 3.0.1 was removed from nixpkgs since it only supports python2";

This was not exposed in `all-packages.nix` so maybe I will just remove it instead of throwing.
