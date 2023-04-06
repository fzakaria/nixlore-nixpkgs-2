From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/snapper: support more options
Date: Thu, 06 Apr 2023 00:07:14 +0000
Message-ID: <221750.rc1159158362@nixpkgs.nixlore.dev>
In-Reply-To: <221750.patch.43e6f67f7536@nixpkgs.nixlore.dev>
References: <221750@nixpkgs.nixlore.dev> <221750.patch.43e6f67f7536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221750#discussion_r1159158362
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

What does this abstraction buy us, aside from confusion? I would recommend we rename the existing options to follow upstream config and put less abstraction between us and upstream. We can directly reference upstream documentation that way and not ask users to do mental conversion in their head that we simply undo.
