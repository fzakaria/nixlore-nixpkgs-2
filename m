From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs.formats: wrap lib.generators.toINIWithGlobalSection in pkgs.formats.ini
Date: Wed, 26 Jul 2023 20:52:51 +0000
Message-ID: <228051.rc1275473411@nixpkgs.nixlore.dev>
In-Reply-To: <228051.rc1270792238@nixpkgs.nixlore.dev>
References: <228051@nixpkgs.nixlore.dev> <228051.rc1270792238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228051#discussion_r1275473411
X-GitHub-Login: infinisil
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

Thanks for pointing this out. This is actually a strict requirement. In particular, it should hold that if `format.type` is valid for a value, `format.generate` should not throw an error for that value.

And doing this will indeed break the example module you gave in the description @tim-tx
