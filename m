From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resholve: 0.5.1 -> 0.6.0, refactor, +binlore
Date: Wed, 22 Sep 2021 10:19:14 +0000
Message-ID: <138080.rc713800326@nixpkgs.nixlore.dev>
In-Reply-To: <138080.rc713618060@nixpkgs.nixlore.dev>
References: <138080@nixpkgs.nixlore.dev> <138080.rc713618060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138080#discussion_r713800326
X-GitHub-Login: abathur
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

because I'm using `set -x`, it'll show up in the trace output. Along with the `PS4` set here it ends up looking like:

```console
[resholve context] : changing directory to /nix/store/f1kc91yzrz5iwhagg9nigp0fwqy4a4j7-shunit2-2019-08-10
```
