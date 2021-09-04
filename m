From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaformatter: fix darwin build
Date: Sat, 04 Sep 2021 20:55:41 +0000
Message-ID: <136297.rc702327581@nixpkgs.nixlore.dev>
In-Reply-To: <136297.rc702235745@nixpkgs.nixlore.dev>
References: <136297@nixpkgs.nixlore.dev> <136297.rc702235745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136297#discussion_r702327581
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14127,10 +14127,7 @@ with pkgs;
>  
>    lttv = callPackage ../development/tools/misc/lttv { };
>  
> -  luaformatter = callPackage ../development/tools/luaformatter
> -    (lib.optionalAttrs stdenv.isDarwin {
> -      stdenv = overrideCC stdenv llvmPackages_latest.clang;
> -    });
> +  luaformatter = callPackage ../development/tools/luaformatter { };

it works! thanks

weird that llvmPackages_latest doesn't work
