From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta.nix: Add package warnings
Date: Fri, 21 Jul 2023 14:17:42 +0000
Message-ID: <177272.rc1270730403@nixpkgs.nixlore.dev>
In-Reply-To: <177272.rc1270689537@nixpkgs.nixlore.dev>
References: <177272@nixpkgs.nixlore.dev> <177272.rc1270689537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177272#discussion_r1270730403
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/substitute/substitute.nix b/pkgs/build-support/substitute/substitute.nix
> @@ -6,7 +6,10 @@ args:
>  # The `replacements` attribute should be a list of list of arguments
>  # to `substitute`, such as `[ "--replace" "sourcetext" "replacementtext" ]`
>  stdenvNoCC.mkDerivation ({
> -  name = if args ? name then args.name else baseNameOf (toString args.src);
> +  # unsafeDiscardStringContext is required here, because calling `lib.getName`
> +  # on the resulting derivation gives the following error:
> +  # "the string '50-coredump.conf' is not allowed to refer to a store path (such as '!out!/nix/store/zgf4bx2jrw6ysjlr3qf4i942z64d6559-systemd-253.5.drv')"
> +  name = if args ? name then args.name else (builtins.unsafeDiscardStringContext (builtins.baseNameOf (toString args.src)));

One way to fix this once and for all would be to extend the idea of https://github.com/NixOS/nix/pull/7260 to `baseNameOf` and pretty much every function that outputs a string-with-context (or do this in `forceStringNoCtx`, which actually seems like a better idea to me now¹), but I'm not going to push this.

1: the idea being that you only get the "string X is not allowed to refer to Y" error if Y actually appears in X
