From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libbacktrace: Add support for NIX_DEBUG_INFO_DIRS
Date: Wed, 04 Jan 2023 15:14:22 +0000
Message-ID: <207611.rc1061587656@nixpkgs.nixlore.dev>
In-Reply-To: <207611.patch.1e0384829d14@nixpkgs.nixlore.dev>
References: <207611@nixpkgs.nixlore.dev> <207611.patch.1e0384829d14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207611#discussion_r1061587656
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libbacktrace/default.nix b/pkgs/development/libraries/libbacktrace/default.nix
> @@ -1,22 +1,52 @@
> [...]
>    configureFlags = [
> -    "--enable-static=${yesno enableStatic}"
> -    "--enable-shared=${yesno enableShared}"
> +    (lib.enableFeature enableStatic "static")
> +    (lib.enableFeature enableShared "shared")
>    ];
> +
> +  doCheck = true;

darwin fails
https://logs.nix.ci/?key=nixos/nixpkgs.207611&attempt_id=64951a18-a8db-47f3-b9a0-10b9a3444a3e
```
dsymutil btest
error: cannot parse the debug map for 'btest': The file was not recognized as a valid object file
make[1]: *** [Makefile:2584: btest.dSYM] Error 1
```
