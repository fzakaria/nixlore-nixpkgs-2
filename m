From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/types: Introduce types.unconditional
Date: Thu, 15 Dec 2022 23:33:15 +0000
Message-ID: <160491.rc1050236506@nixpkgs.nixlore.dev>
In-Reply-To: <160491.patch.c66b032a53d7@nixpkgs.nixlore.dev>
References: <160491@nixpkgs.nixlore.dev> <160491.patch.c66b032a53d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160491#discussion_r1050236506
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -645,16 +645,22 @@ rec {
> [...]
>          # (nixos-option detects this specific error message and gives it special
>          # handling.  If changed here, please change it there too.)
>          throw "The option `${showOption loc}' is used but not defined.";
>  
> -    isDefined = defsFinal != [];
> +    # Note: We use `or true` in case `lib.types` from an older nixpkgs version
> +    # that doesn't set `conditional` is used. Avoids some trouble down the road
> +    isDefined = type.conditional or true -> defsFinal != [];

Let's maybe factor out the two `type.conditional or true`s
