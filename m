From: "Technius" <Technius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_14.{mlir,flang}: init
Date: Sat, 06 Aug 2022 18:23:07 +0000
Message-ID: <163878.rc939558705@nixpkgs.nixlore.dev>
In-Reply-To: <163878.patch.2cfb66453be2@nixpkgs.nixlore.dev>
References: <163878@nixpkgs.nixlore.dev> <163878.patch.2cfb66453be2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163878#discussion_r939558705
X-GitHub-Login: Technius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/14/mlir/default.nix b/pkgs/development/compilers/llvm/14/mlir/default.nix
> @@ -0,0 +1,88 @@
> [...]
> +  '';
> +
> +  postInstall = ''
> +    install -Dm755 -t $out/bin ${lib.concatMapStringsSep " " (x: "bin/${x}") bins}
> +
> +    mkdir -p $out/share/vim-plugins/
> +    cp -r ../utils/vim $out/share/vim-plugins/mlir
> +    install -Dt $out/share/emacs/site-lisp ../utils/emacs/mlir-mode.el

I think the `MLIRConfig.cmake` might also need to be fixed up here or somewhere else. Since the output is split, the `$lib/lib/cmake` folder will be moved to `$dev/lib/cmake`, which might invalidate some variables like [`MLIR_CMAKE_DIR`](https://github.com/llvm/llvm-project/blob/f28c006a5895fc0e329fe15fead81e37457cb1d1/mlir/cmake/modules/MLIRConfig.cmake.in#L9).
