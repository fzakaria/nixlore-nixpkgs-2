From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fixes for pkgsLLVM with llvmPackages_{15,16,git}
Date: Thu, 03 Aug 2023 01:23:31 +0000
Message-ID: <246577.rc1282547201@nixpkgs.nixlore.dev>
In-Reply-To: <246577.patch.6ba1b5b0b3e5@nixpkgs.nixlore.dev>
References: <246577@nixpkgs.nixlore.dev> <246577.patch.6ba1b5b0b3e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246577#discussion_r1282547201
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/16/default.nix b/pkgs/development/compilers/llvm/16/default.nix
> @@ -306,6 +322,13 @@ in let
>        bintools = bintools';
>        extraPackages = [ ];
>        extraBuildCommands = mkExtraBuildCommands0 cc;
> +      nixSupport.cc-cflags = [

This breaks the Darwin stdenv bootstrap, which needs to use clangNoCompilerRtWithLibc to build Bash, Libsystem, CF, and their dependencies. It can’t use regular clang (with compiler-rt) because compiler-rt depends on CoreFoundation for ASAN. After those have been built, then it builds compiler-rt.

```suggestion
      nixSupport.cc-cflags = lib.optionals (!stdenv.hostPlatform.isDarwin) [
```
