From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta.nix: Add package warnings
Date: Sun, 17 Sep 2023 16:10:57 +0000
Message-ID: <177272.rc1328112389@nixpkgs.nixlore.dev>
In-Reply-To: <177272.rc1275403624@nixpkgs.nixlore.dev>
References: <177272@nixpkgs.nixlore.dev> <177272.rc1275403624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177272#discussion_r1328112389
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

Turns out I can work around this by wrapping the values in `toString`, then passing in `null` will simply print null instead of throwing a type error.
