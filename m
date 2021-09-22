From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resholve: 0.5.1 -> 0.6.0, refactor, +binlore
Date: Wed, 22 Sep 2021 11:33:29 +0000
Message-ID: <138080.rc713849407@nixpkgs.nixlore.dev>
In-Reply-To: <138080.rc713618060@nixpkgs.nixlore.dev>
References: <138080@nixpkgs.nixlore.dev> <138080.rc713618060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138080#discussion_r713849407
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

Clever! Thank you!
