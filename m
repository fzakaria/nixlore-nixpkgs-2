From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/snapper: support more options
Date: Sat, 08 Apr 2023 16:28:26 +0000
Message-ID: <221750.rc1161131258@nixpkgs.nixlore.dev>
In-Reply-To: <221750.rc1159158362@nixpkgs.nixlore.dev>
References: <221750@nixpkgs.nixlore.dev> <221750.rc1159158362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221750#discussion_r1161131258
X-GitHub-Login: aanderse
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

For some reason I thought this functionality was added to NixOS... but after looking it appears it is not.

What you can do in this case is keep the option around but don't advertise it (you can add `internal = true;`, set type to `nullOr ...`) and then add `warnings` or `assertions` if someone uses the option.

Let me know if you need a hand with any of that.
