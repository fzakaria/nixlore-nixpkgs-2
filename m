From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_13: init at 13.0.0-rc1
Date: Wed, 04 Aug 2021 15:18:55 +0000
Message-ID: <132643.rc682717093@nixpkgs.nixlore.dev>
In-Reply-To: <132643.patch.f3f86d47220e@nixpkgs.nixlore.dev>
References: <132643@nixpkgs.nixlore.dev> <132643.patch.f3f86d47220e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132643#discussion_r682717093
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/13/clang/default.nix b/pkgs/development/compilers/llvm/13/clang/default.nix
> @@ -0,0 +1,123 @@
> [...]
> +    '';
> +
> +    outputs = [ "out" "lib" "dev" "python" ];
> +
> +    # Clang expects to find LLVMgold in its own prefix
> +    postInstall = ''
> +      if [ -e ${libllvm.lib}/lib/LLVMgold.so ]; then
> +        ln -sv ${libllvm.lib}/lib/LLVMgold.so $lib/lib

Any reason not to use `clang-11-12-LLVMgold-path.patch`? See also #123551.
