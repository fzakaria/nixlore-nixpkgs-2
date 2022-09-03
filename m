From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvm*: Fix core usage & remove progress bar in tests
Date: Sat, 03 Sep 2022 20:45:19 +0000
Message-ID: <188540.rc962200202@nixpkgs.nixlore.dev>
In-Reply-To: <188540.rc962192841@nixpkgs.nixlore.dev>
References: <188540@nixpkgs.nixlore.dev> <188540.rc962192841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188540#discussion_r962200202
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/git/llvm/default.nix b/pkgs/development/compilers/llvm/git/llvm/default.nix
> @@ -99,6 +99,13 @@ in stdenv.mkDerivation (rec {
>      patchShebangs test/BugPoint/compile-custom.ll.py
>    '';
>  
> +  preConfigure = ''
> +    # Workaround for configure flags that need to have spaces
> +    cmakeFlagsArray+=(
> +      -DLLVM_LIT_ARGS='-svj''${NIX_BUILD_CORES} --no-progress-bar'

The Nixpkgs manual [remarks about this detail](https://nixos.org/manual/nixpkgs/stable/#var-stdenv-configureFlagsArray) & [advises to use](https://nixos.org/manual/nixpkgs/stable/#var-stdenv-makeFlagsArray) `*FlagsArray` for these particular cases, `preConfigure` seemed like the best place for this.
