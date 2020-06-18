From: "berbiche" <berbiche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] byobu: add screen backend
Date: Thu, 18 Jun 2020 04:10:13 +0000
Message-ID: <90430.rc441957591@nixpkgs.nixlore.dev>
In-Reply-To: <90430.patch.3ac1ffe8b22c@nixpkgs.nixlore.dev>
References: <90430@nixpkgs.nixlore.dev> <90430.patch.3ac1ffe8b22c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90430#discussion_r441957591
X-GitHub-Login: berbiche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/byobu/default.nix b/pkgs/tools/misc/byobu/default.nix
> @@ -1,5 +1,8 @@
> -{ stdenv, fetchurl, python3, perl, textual-window-manager }:
> +{ stdenv, fetchurl, python3, perl, textual-window-manager, screen, newt, makeWrapper }:
>  
> +let
> +  newtPythonLib = "${newt}/lib/python3/site-packages";
> +in

This is quite ugly, surely there is a better way to do this?
