From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_11.compiler-rt: fix build on x86_64-darwin
Date: Tue, 18 May 2021 16:00:13 +0000
Message-ID: <123524.rc634526109@nixpkgs.nixlore.dev>
In-Reply-To: <123524.patch.2794edad9ff4@nixpkgs.nixlore.dev>
References: <123524@nixpkgs.nixlore.dev> <123524.patch.2794edad9ff4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123524#discussion_r634526109
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/11/compiler-rt/default.nix b/pkgs/development/compilers/llvm/11/compiler-rt/default.nix
> @@ -25,19 +25,20 @@ stdenv.mkDerivation {
> [...]
> -  ] ++ lib.optionals ((useLLVM || isDarwin || bareMetal) && !haveLibc) [
> +  ] ++ lib.optionals ((useLLVM || bareMetal) && !haveLibc) [
>      "-DCMAKE_C_COMPILER_WORKS=ON"
>      "-DCMAKE_CXX_COMPILER_WORKS=ON"
>      "-DCOMPILER_RT_BAREMETAL_BUILD=ON"
>      "-DCMAKE_SIZEOF_VOID_P=${toString (stdenv.hostPlatform.parsed.cpu.bits / 8)}"
> -  ] ++ lib.optionals ((useLLVM || isDarwin) && !haveLibc) [
> +  ] ++ lib.optionals (useLLVM && !haveLibc) [

```suggestion
  ] ++ lib.optionals (!haveLibc) [
```
@s1341 I think this will still be fine for android? No reason not to link bionic right?
