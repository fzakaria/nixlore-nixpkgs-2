From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/snapper: support more options
Date: Thu, 06 Apr 2023 05:18:28 +0000
Message-ID: <221750.rc1159292595@nixpkgs.nixlore.dev>
In-Reply-To: <221750.rc1159158362@nixpkgs.nixlore.dev>
References: <221750@nixpkgs.nixlore.dev> <221750.rc1159158362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221750#discussion_r1159292595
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

Also, what would be the best way to represent the renaming of `services.snapper.configs.<name>.subvolume` to `services.snapper.configs.<name>.SUBVOLUME`? I don't think `mkRenamedOptionModule` will work because the path has that dynamic `<name>` part in it, and `SUBVOLUME` should be a required option. I could give it a `nullOr` type and a `default = null;`, and manually throw an error if neither `subvolume` nor `SUBVOLUME` is present and non-null. Is there a better approach?
