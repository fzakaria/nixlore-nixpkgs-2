From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nnn: add withIcon/withNerdIcon options
Date: Wed, 20 Jan 2021 13:00:19 +0000
Message-ID: <110053.rc560941257@nixpkgs.nixlore.dev>
In-Reply-To: <110053.rc560732505@nixpkgs.nixlore.dev>
References: <110053@nixpkgs.nixlore.dev> <110053.rc560732505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110053#discussion_r560941257
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/nnn/default.nix b/pkgs/applications/misc/nnn/default.nix
> @@ -1,4 +1,9 @@
> [...]
> +{ lib, stdenv, fetchFromGitHub, pkg-config, ncurses, readline
> +, conf ? null, withIcons ? false, withNerdIcons ? false }:
> +
> +# Mutually exclusive options
> +assert withIcons -> withNerdIcons == false;
> +assert withNerdIcons -> withIcons == false;
>  
>  with lib;

Done.
