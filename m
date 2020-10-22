From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] lib: Use Nix's static scope checking, fix error message, optimize
Date: Thu, 22 Oct 2020 10:52:31 +0000
Message-ID: <101139.rc510066234@nixpkgs.nixlore.dev>
In-Reply-To: <101139.patch.c9f8f66248dd@nixpkgs.nixlore.dev>
References: <101139@nixpkgs.nixlore.dev> <101139.patch.c9f8f66248dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101139#discussion_r510066234
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -1,11 +1,15 @@
> [...]
> +let
> +  inherit (lib)
> +    isAttrs isBool isDerivation isFunction isInt isList isString
> +    all collect concatMap concatLists elemAt filter foldl' head length mapAttrs optionals optional take
> +    ;
> +  inherit (lib.attrsets) optionalAttrs;
> +  inherit (lib.strings) concatMapStrings concatStringsSep;
> +  inherit (lib.types) mkOptionType;

correct import list
