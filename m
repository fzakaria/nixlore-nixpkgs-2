From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fsverity-utils: init at 1.5
Date: Wed, 06 Jul 2022 11:36:17 +0000
Message-ID: <154572.rc914734928@nixpkgs.nixlore.dev>
In-Reply-To: <154572.rc880790442@nixpkgs.nixlore.dev>
References: <154572@nixpkgs.nixlore.dev> <154572.rc880790442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154572#discussion_r914734928
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/fsverity-utils/default.nix b/pkgs/os-specific/linux/fsverity-utils/default.nix
> @@ -0,0 +1,51 @@
> +{ stdenv
> +, lib
> +, fetchgit
> +, openssl
> +, enableShared ? !stdenv.hostPlatform.isStatic
> +, enableManpages ? false

```
λ rg 'enableManpages \?' --count
pkgs/development/compilers/llvm/11/clang/default.nix:1
pkgs/development/compilers/llvm/8/clang/default.nix:1
pkgs/development/compilers/llvm/12/llvm/default.nix:1
pkgs/development/compilers/llvm/12/clang/default.nix:1
pkgs/development/compilers/llvm/7/clang/default.nix:1
pkgs/development/compilers/llvm/6/llvm/default.nix:1
pkgs/development/compilers/llvm/12/lldb/default.nix:1
pkgs/development/compilers/llvm/10/llvm/default.nix:1
pkgs/development/compilers/llvm/13/llvm/default.nix:1
pkgs/development/compilers/llvm/13/clang/default.nix:1
pkgs/development/compilers/llvm/8/llvm/default.nix:1
pkgs/development/compilers/llvm/13/lldb/default.nix:1
pkgs/development/compilers/llvm/7/llvm/default.nix:1
pkgs/development/compilers/llvm/git/clang/default.nix:1
pkgs/development/compilers/llvm/git/lldb/default.nix:1
pkgs/development/compilers/llvm/10/lldb/default.nix:1
pkgs/development/compilers/llvm/14/lldb/default.nix:1
pkgs/development/compilers/llvm/11/llvm/default.nix:1
pkgs/development/compilers/llvm/rocm/llvm/default.nix:1
pkgs/development/compilers/llvm/14/llvm/default.nix:1
pkgs/development/compilers/llvm/git/llvm/default.nix:1
pkgs/development/compilers/llvm/10/clang/default.nix:1
pkgs/development/compilers/llvm/5/clang/default.nix:1
pkgs/development/compilers/llvm/5/llvm/default.nix:1
pkgs/development/compilers/llvm/14/clang/default.nix:1
pkgs/development/compilers/llvm/11/lldb/default.nix:1
pkgs/development/compilers/llvm/6/clang/default.nix:1
pkgs/development/compilers/llvm/9/clang/default.nix:1
pkgs/development/compilers/llvm/9/llvm/default.nix:1
λ rg 'enableDocs \?' --count
pkgs/development/libraries/opencv/4.x.nix:1
pkgs/development/libraries/pipewire/wireplumber.nix:1
pkgs/applications/science/electronics/xyce/default.nix:1
pkgs/applications/science/misc/openmvg/default.nix:1
pkgs/applications/science/math/singular/default.nix:1
pkgs/development/compilers/ghc/head.nix:1
pkgs/development/compilers/ghc/9.0.2.nix:1
pkgs/development/compilers/ghc/8.10.7.nix:1
pkgs/development/compilers/ghc/9.2.3.nix:1
pkgs/development/compilers/ghc/8.8.4.nix:1
```

I can make it default enabled on and have people override it off. Or I can have it turn off when built for something like musl or static
