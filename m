From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs.formats: wrap lib.generators.toINIWithGlobalSection in pkgs.formats.ini
Date: Fri, 21 Jul 2023 15:11:16 +0000
Message-ID: <228051.rc1270792238@nixpkgs.nixlore.dev>
In-Reply-To: <228051.patch.677de6823f30@nixpkgs.nixlore.dev>
References: <228051@nixpkgs.nixlore.dev> <228051.patch.677de6823f30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228051#discussion_r1270792238
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -120,18 +122,26 @@ rec {
>          else
>            singleIniAtom;
>  
> -    in attrsOf (attrsOf iniAtom);
> +    in
> +      if withGlobalSection then attrsOf (attrsOf (either iniAtom (attrsOf iniAtom)))

Adding type hints that this attrset has exactly two keys (`globalSection` and `sections`) rather than accepting any attrset would be nice in case anyone typo'd or something. The code specifically only passes those options on to the generator function, which'd mean passing something like `{ foo = "bar"; globalSection = {}; sections = {}; }` might go unnoticed.

IMHO not a strict requirement, but an improvement.
