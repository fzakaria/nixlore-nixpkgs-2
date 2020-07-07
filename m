From: "berbiche" <berbiche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] byobu: add screen backend
Date: Tue, 07 Jul 2020 01:26:36 +0000
Message-ID: <90430.rc450561193@nixpkgs.nixlore.dev>
In-Reply-To: <90430.rc450557151@nixpkgs.nixlore.dev>
References: <90430@nixpkgs.nixlore.dev> <90430.rc450557151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90430#discussion_r450561193
X-GitHub-Login: berbiche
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

Thanks I removed it
