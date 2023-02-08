From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/envfs: use configured environment.usrbinenv and environment.binsh, add extraFallbackPath options
Date: Wed, 08 Feb 2023 14:27:48 +0000
Message-ID: <213601.rc1100214227@nixpkgs.nixlore.dev>
In-Reply-To: <213601.patch.1c664befd4c1@nixpkgs.nixlore.dev>
References: <213601@nixpkgs.nixlore.dev> <213601.patch.1c664befd4c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213601#discussion_r1100214227
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/envfs.nix b/nixos/modules/tasks/filesystems/envfs.nix
> @@ -31,11 +31,19 @@ in {
> [...]
> +
>        package = lib.mkOption {
>          type = lib.types.package;
> -        description = lib.mdDoc "Which package to use for the envfs.";
>          default = pkgs.envfs;
>          defaultText = lib.literalExpression "pkgs.envfs";
> +        description = lib.mdDoc "Which package to use for the envfs.";
> +      };

Let's do something like this:
```suggestion
      fallbackPathPackage = lib.mkOption {
        type = lib.types.package;
        description = lib.mdDoc "package that contains fallback executables in case not other executable is found";
        default = <TODO>;
      };
```
