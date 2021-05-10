From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Support aarch64-android using minimal prebuilt components
Date: Mon, 10 May 2021 03:53:36 +0000
Message-ID: <117591.rc629033634@nixpkgs.nixlore.dev>
In-Reply-To: <117591.rc628914287@nixpkgs.nixlore.dev>
References: <117591@nixpkgs.nixlore.dev> <117591.rc628914287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117591#discussion_r629033634
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/12/compiler-rt/default.nix b/pkgs/development/compilers/llvm/12/compiler-rt/default.nix
> @@ -30,22 +31,24 @@ stdenv.mkDerivation rec {
> [...]
> +  ] ++ lib.optionals (bareMetal || !haveLibc) [
>      "-DCOMPILER_RT_OS_DIR=baremetal"
>    ] ++ lib.optionals (stdenv.hostPlatform.isDarwin) [
>      "-DDARWIN_macosx_OVERRIDE_SDK_VERSION=ON"
>      "-DDARWIN_osx_ARCHS=${stdenv.hostPlatform.darwinArch}"
>      "-DDARWIN_osx_BUILTIN_ARCHS=${stdenv.hostPlatform.darwinArch}"
> +  ] ++ lib.optionals (stdenv.hostPlatform.isAndroid) [
> +    "-DLLVM_ENABLE_PER_TARGET_RUNTIME_DIR=ON"

This I broke but have fixed in my last PR #122399.
