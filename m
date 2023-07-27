From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta.nix: Add package warnings
Date: Thu, 27 Jul 2023 17:42:25 +0000
Message-ID: <177272.rc1276618816@nixpkgs.nixlore.dev>
In-Reply-To: <177272.rc1275403624@nixpkgs.nixlore.dev>
References: <177272@nixpkgs.nixlore.dev> <177272.rc1275403624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177272#discussion_r1276618816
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

I honestly don't know more about it other than that error message. I think the issue is always there, but until now nobody was calling `getName` on all our packages so it never surfaced.
