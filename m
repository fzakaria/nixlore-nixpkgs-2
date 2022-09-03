From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvm*: Fix core usage & remove progress bar in tests
Date: Sat, 03 Sep 2022 19:11:20 +0000
Message-ID: <188540.rc962192841@nixpkgs.nixlore.dev>
In-Reply-To: <188540.patch.bd332c848c52@nixpkgs.nixlore.dev>
References: <188540@nixpkgs.nixlore.dev> <188540.patch.bd332c848c52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188540#discussion_r962192841
X-GitHub-Login: primeos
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

Strange, this is a bit surprising to me but IIRC the Nixpkgs abstractions do indeed often strip/replace quotes (among other processing steps or there's a quoting related bug in the code - Bash/shell quoting is unfortunately easy to get wrong...).

It'd be nice if we could avoid that preConfigure workaround but I guess not so that looks fine to me.
