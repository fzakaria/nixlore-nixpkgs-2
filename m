From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] stdenvBootstrapTools: fix cycle on aarch64-darwin
Date: Thu, 20 Oct 2022 12:03:44 +0000
Message-ID: <196909.rc1000536298@nixpkgs.nixlore.dev>
In-Reply-To: <196909.patch.e0c70d5e0fb1@nixpkgs.nixlore.dev>
References: <196909@nixpkgs.nixlore.dev> <196909.patch.e0c70d5e0fb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196909#discussion_r1000536298
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/10/compiler-rt/default.nix b/pkgs/development/compilers/llvm/10/compiler-rt/default.nix
> @@ -25,7 +25,7 @@ stdenv.mkDerivation {
>      "-DCOMPILER_RT_DEFAULT_TARGET_ONLY=ON"
>      "-DCMAKE_C_COMPILER_TARGET=${stdenv.hostPlatform.config}"
>      "-DCMAKE_ASM_COMPILER_TARGET=${stdenv.hostPlatform.config}"
> -  ] ++ lib.optionals (haveLibc && !isMusl) [
> +  ] ++ lib.optionals (haveLibc && stdenv.hostPlatform.libc == "glibc") [

```suggestion
  ] ++ lib.optionals (haveLibc && stdenv.hostPlatform.isGnu) [
```
I think we could be able to use this here
