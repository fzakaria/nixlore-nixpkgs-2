From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resholve: 0.5.1 -> 0.6.0, refactor, +binlore
Date: Wed, 22 Sep 2021 06:07:30 +0000
Message-ID: <138080.rc713618060@nixpkgs.nixlore.dev>
In-Reply-To: <138080.patch.08b791a01b35@nixpkgs.nixlore.dev>
References: <138080@nixpkgs.nixlore.dev> <138080.patch.08b791a01b35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138080#discussion_r713618060
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/resholve/resholve-package.nix b/pkgs/development/misc/resholve/resholve-package.nix
> @@ -87,10 +88,19 @@ let
> [...]
> -      pushd "$out"
> -      ${builtins.concatStringsSep "\n" (makeCommands solutions)}
> -      popd
> +      (
> +        cd "$out"
> +        PS4=$'\x1f'"\033[33m[resholve context]\033[0m "
> +        set -x
> +        : changing directory to $PWD

I have a question regarding this line.
I know that the `:` operator is a no-op. I've seen it used to redefine some variables.
I don't understand what is happening on that line.
Are you adding the `:` so that the rest of the line will not be interpreted ?
The rest of the line won't be echoed though right ?
