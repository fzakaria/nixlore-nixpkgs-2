From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/snapper: support more options
Date: Sun, 09 Apr 2023 06:26:16 +0000
Message-ID: <221750.rc1161224507@nixpkgs.nixlore.dev>
In-Reply-To: <221750.rc1159158362@nixpkgs.nixlore.dev>
References: <221750@nixpkgs.nixlore.dev> <221750.rc1159158362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221750#discussion_r1161224507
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

Since this module was basically useless without users defining `extraConfig`, if we're dropping support for `extraConfig` almost all users will need to migrate their configs anyway. In which case, I don't really see any point in supporting the legacy names, so I didn't keep options for them around, merely added assertions that check for them.
