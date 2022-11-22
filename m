From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dar: cleanup
Date: Tue, 22 Nov 2022 06:21:37 +0000
Message-ID: <202310.rc1028907504@nixpkgs.nixlore.dev>
In-Reply-To: <202310.patch.6061e43de34e@nixpkgs.nixlore.dev>
References: <202310@nixpkgs.nixlore.dev> <202310.patch.6061e43de34e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202310#discussion_r1028907504
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/dar/default.nix b/pkgs/tools/backup/dar/default.nix
> @@ -1,41 +1,62 @@
> [...]
> -with lib;
> -
>  let
> -  # Fails to build with clang on Darwin:
> +  # Fails to build with clang-11 on Darwin:
>    # error: exception specification of overriding function is more lax than base version
> -  stdenv = gccStdenv;
> +  stdenv = if args.stdenv.isDarwin then llvmPackages_12.stdenv else args.stdenv;

We can move this to `all-packages.nix`, i.e.

```
  dar = callPackage ../tools/backup/dar {
    stdenv = if stdenv.isDarwin then llvmPackages_12.stdenv else stdenv;
  };
```
