From: "glittershark" <glittershark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] byobu: add screen backend
Date: Fri, 23 Oct 2020 00:23:56 +0000
Message-ID: <90430.rc510530901@nixpkgs.nixlore.dev>
In-Reply-To: <90430.patch.3ac1ffe8b22c@nixpkgs.nixlore.dev>
References: <90430@nixpkgs.nixlore.dev> <90430.patch.3ac1ffe8b22c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90430#discussion_r510530901
X-GitHub-Login: glittershark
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
> +  inherit (stdenv) lib;
> +  pythonEnv = python3.withPackages(ps: with ps; [ snack ]);

```suggestion
  pythonEnv = python3.withPackages (ps: with ps; [ snack ]);
```
