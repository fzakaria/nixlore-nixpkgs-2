From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/man-db: use nativeBuildInputs
Date: Sun, 18 Dec 2022 19:31:18 +0000
Message-ID: <206709.rc1051653583@nixpkgs.nixlore.dev>
In-Reply-To: <206709.patch.a6fa6abb15c2@nixpkgs.nixlore.dev>
References: <206709@nixpkgs.nixlore.dev> <206709.patch.a6fa6abb15c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206709#discussion_r1051653583
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/man-db.nix b/nixos/modules/misc/man-db.nix
> @@ -52,13 +52,11 @@ in
> [...]
>      environment.etc."man_db.conf".text =
>        let
> -        mandbForBuild = if pkgs.stdenv.hostPlatform == pkgs.stdenv.buildPlatform then
> -                          cfg.package
> -                        else
> -                          pkgs.buildPackages.man-db;
> -        manualCache = pkgs.runCommand "man-cache" { } ''
> +        manualCache = pkgs.runCommand "man-cache" {

For splicing to work correctly you need to put the man cache in a separate file and use callPackage to pull in man-db. However we cannot use callPackage here because `cfg.package` will also not work with splicing and always pull in the architecture that one tries to build for.
