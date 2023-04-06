From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/snapper: support more options
Date: Thu, 06 Apr 2023 20:53:19 +0000
Message-ID: <221750.rc1160250065@nixpkgs.nixlore.dev>
In-Reply-To: <221750.rc1159158362@nixpkgs.nixlore.dev>
References: <221750@nixpkgs.nixlore.dev> <221750.rc1159158362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221750#discussion_r1160250065
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/snapper.nix b/nixos/modules/services/misc/snapper.nix
> @@ -3,7 +3,101 @@
>  with lib;
>  
>  let
> +  inherit (lib.strings) concatMapStrings concatMapStringsSep escape removeSuffix toUpper;
> +
>    cfg = config.services.snapper;
> +
> +  camelToCaps = with builtins; s: toUpper (concatMapStrings (p: if isList p then "${elemAt p 0}_${elemAt p 1}" else p) (split "([^A-Z])([A-Z])" s));

> We have `mkRenamedOption` for this.

@SuperSandro2000, I have only found `mkRenamedOptionModule`, which as far as I can tell expects the full attribute paths in question to be statically known. How would I use it with `services.snapper.configs.<name>.subvolume`, where the `<name>` part is variable?
