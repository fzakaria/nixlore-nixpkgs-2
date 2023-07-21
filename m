From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta.nix: Add package warnings
Date: Fri, 21 Jul 2023 13:42:50 +0000
Message-ID: <177272.rc1270693122@nixpkgs.nixlore.dev>
In-Reply-To: <177272.rc1270689537@nixpkgs.nixlore.dev>
References: <177272@nixpkgs.nixlore.dev> <177272.rc1270689537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177272#discussion_r1270693122
X-GitHub-Login: piegamesde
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

Actually, I haven't tried. On the one hand it should work without, on the other hand only when using `getName`. Accessing `name` directly in other contexts would yield the same problem again. (So at the very least the comment mentioning `lib.getName` is now wrong)

Ideally, we'd fix all `name` attributes instead of `getName` IMO, but that's a big round of whack-a-mole to play
