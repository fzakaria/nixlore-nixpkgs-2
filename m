From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_11.compiler-rt: fix build on x86_64-darwin
Date: Tue, 18 May 2021 15:58:24 +0000
Message-ID: <123524.rc634523269@nixpkgs.nixlore.dev>
In-Reply-To: <123524.patch.2794edad9ff4@nixpkgs.nixlore.dev>
References: <123524@nixpkgs.nixlore.dev> <123524.patch.2794edad9ff4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123524#discussion_r634523269
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/11/compiler-rt/default.nix b/pkgs/development/compilers/llvm/11/compiler-rt/default.nix
> @@ -25,19 +25,20 @@ stdenv.mkDerivation {
> [...]
> +  ] ++ lib.optionals (useLLVM || bareMetal || isMusl ||
> +                      (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64)) [
>      "-DCOMPILER_RT_BUILD_SANITIZERS=OFF"
>      "-DCOMPILER_RT_BUILD_XRAY=OFF"
>      "-DCOMPILER_RT_BUILD_LIBFUZZER=OFF"
>      "-DCOMPILER_RT_BUILD_PROFILE=OFF"
> -  ] ++ lib.optionals ((useLLVM || isDarwin || bareMetal) && !haveLibc) [
> +  ] ++ lib.optionals ((useLLVM || bareMetal) && !haveLibc) [

```suggestion
  ] ++ lib.optionals (!haveLibc || bareMetal) [
```
