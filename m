From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta.nix: Add package warnings
Date: Sun, 17 Sep 2023 16:26:28 +0000
Message-ID: <177272.rc1328114168@nixpkgs.nixlore.dev>
In-Reply-To: <177272.rc1270689537@nixpkgs.nixlore.dev>
References: <177272@nixpkgs.nixlore.dev> <177272.rc1270689537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177272#discussion_r1328114168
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

Okay, so turns out to fix the problem at the generation site I'd have to fix every builder which might generate a default name from other parameters, or I could go one level deeper and add the `unsafeDiscardStringContext` somewhere in `mkDerivation`. I have no idea to which extend this is safe or not.

The same thing applies for my workaround adding `builtins.unsafeDiscardStringContext` to `lib.getName` (CC @infinisil).

I'm currently thinking about removing all my commits regarding this again, and instead simply call `lib.getName (builtins.unsafeDiscardStringContext pkgs)` in my code where needed. There I can at least guarantee that doing so is safe.
