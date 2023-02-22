From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: Allow the linker to be chosen independently
Date: Wed, 22 Feb 2023 16:15:42 +0000
Message-ID: <122778.rc1114577086@nixpkgs.nixlore.dev>
In-Reply-To: <122778.patch.18c38f8aee73@nixpkgs.nixlore.dev>
References: <122778@nixpkgs.nixlore.dev> <122778.patch.18c38f8aee73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122778#discussion_r1114577086
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -48,7 +48,22 @@ in
>        lib.mapNullable (rs: rs ++ [ bintools ]) (stdenv.allowedRequisites or null);
>    };
>  
> -  stdenvNoLibs = mkStdenvNoLibs stdenv;
> +  stdenvNoLibs =
> +    if stdenv.hostPlatform != stdenv.buildPlatform && (stdenv.hostPlatform.isDarwin || stdenv.hostPlatform.isDarwin.useLLVM or false)

`if stdenv.hostPlatform != stdenv.buildPlatform && (stdenv.hostPlatform.isDarwin || stdenv.hostPlatform.isDarwin.useLLVM or false)`

should be

`if stdenv.hostPlatform != stdenv.buildPlatform && (stdenv.hostPlatform.isDarwin || stdenv.hostPlatform.useLLVM or false)`

```
nix-repl> pkgsCross.x86_64-freebsd.stdenv.hostPlatform.useLLVM
true
```
