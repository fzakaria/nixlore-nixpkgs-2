From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nnn: add withIcon/withNerdIcon options
Date: Wed, 20 Jan 2021 13:53:20 +0000
Message-ID: <110053.rc560975260@nixpkgs.nixlore.dev>
In-Reply-To: <110053.patch.209d2c531429@nixpkgs.nixlore.dev>
References: <110053@nixpkgs.nixlore.dev> <110053.patch.209d2c531429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110053#discussion_r560975260
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/nnn/default.nix b/pkgs/applications/misc/nnn/default.nix
> @@ -1,6 +1,9 @@
> -{ lib, stdenv, fetchFromGitHub, pkg-config, ncurses, readline, conf ? null }:
> +{ lib, stdenv, fetchFromGitHub, pkg-config, ncurses, readline
> +, conf ? null, withIcons ? false, withNerdIcons ? false }:
>  
> -with lib;
> +# Mutually exclusive options
> +assert withIcons -> withNerdIcons == false;
> +assert withNerdIcons -> withIcons == false;

I think we only need one line but fine for me.
