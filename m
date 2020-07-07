From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] byobu: add screen backend
Date: Tue, 07 Jul 2020 01:10:49 +0000
Message-ID: <90430.rc450557151@nixpkgs.nixlore.dev>
In-Reply-To: <90430.patch.3ac1ffe8b22c@nixpkgs.nixlore.dev>
References: <90430@nixpkgs.nixlore.dev> <90430.patch.3ac1ffe8b22c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90430#discussion_r450557151
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/byobu/default.nix b/pkgs/tools/misc/byobu/default.nix
> @@ -1,5 +1,10 @@
> -{ stdenv, fetchurl, python3, perl, textual-window-manager }:
> +{ stdenv, fetchurl, makeWrapper, ncurses, python3, perl, textual-window-manager,
> +  gettext, vim, bc, screen }:
>  
> +let
> +  pythonEnv = python3.withPackages(ps: [ps.snack]);
> +  binPath = stdenv.lib.makeBinPath [ screen textual-window-manager ];

usage of this is commented out. is it needed?
