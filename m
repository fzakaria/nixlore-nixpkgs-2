From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Support aarch64-android using minimal prebuilt components
Date: Tue, 30 Mar 2021 15:40:15 +0000
Message-ID: <117591.rc604214251@nixpkgs.nixlore.dev>
In-Reply-To: <117591@nixpkgs.nixlore.dev>
References: <117591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117591#discussion_r604214251
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/11/compiler-rt/default.nix b/pkgs/development/compilers/llvm/11/compiler-rt/default.nix
> @@ -33,20 +35,22 @@ stdenv.mkDerivation rec {
> [...]
> +  ] ++ lib.optionals bareMetal [
>      "-DCMAKE_C_COMPILER_WORKS=ON"
>      "-DCMAKE_CXX_COMPILER_WORKS=ON"
>      "-DCOMPILER_RT_BAREMETAL_BUILD=ON"
> +    "-DCMAKE_C_FLAGS=-nodefaultlibs"
>      "-DCMAKE_SIZEOF_VOID_P=${toString (stdenv.hostPlatform.parsed.cpu.bits / 8)}"
>    ] ++ lib.optionals (useLLVM) [
>      "-DCOMPILER_RT_BUILD_BUILTINS=ON"

```suggestion
    "-DCOMPILER_RT_BUILD_BUILTINS=ON"
  ] ++ lib.optionals (useLLVM && !haveLibc) [
```
