From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/man-db: use nativeBuildInputs
Date: Sun, 18 Dec 2022 21:30:32 +0000
Message-ID: <206709.rc1051669234@nixpkgs.nixlore.dev>
In-Reply-To: <206709.rc1051653583@nixpkgs.nixlore.dev>
References: <206709@nixpkgs.nixlore.dev> <206709.rc1051653583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206709#discussion_r1051669234
X-GitHub-Login: SuperSandro2000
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

If that wouldn't work we should fix it and make it work but according to @Artturin it should work.
