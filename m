From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_11.compiler-rt: fix build on x86_64-darwin
Date: Tue, 18 May 2021 15:50:11 +0000
Message-ID: <123524.rc634516174@nixpkgs.nixlore.dev>
In-Reply-To: <123524.patch.2794edad9ff4@nixpkgs.nixlore.dev>
References: <123524@nixpkgs.nixlore.dev> <123524.patch.2794edad9ff4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123524#discussion_r634516174
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/11/compiler-rt/default.nix b/pkgs/development/compilers/llvm/11/compiler-rt/default.nix
> @@ -25,19 +25,20 @@ stdenv.mkDerivation {
>      "-DCOMPILER_RT_DEFAULT_TARGET_ONLY=ON"
>      "-DCMAKE_C_COMPILER_TARGET=${stdenv.hostPlatform.config}"
>      "-DCMAKE_ASM_COMPILER_TARGET=${stdenv.hostPlatform.config}"
> -  ] ++ lib.optionals (useLLVM || isDarwin || bareMetal || isMusl) [
> +  ] ++ lib.optionals (useLLVM || bareMetal || isMusl ||
> +                      (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64)) [

I think we can just do this! Everything else I think we just beating around the bush.
```suggestion
  ] ++ lib.optionals (!haveLibc || baremetal || isMusl /* || isNewDarwinBootstrap */) [
```

> I don't know why it doesn't build for aarch64-darwin though.

Well it doesn't build for musl either so we could just chalk it up to these being brittle or something.
