From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_13: init at 13.0.0-rc1
Date: Wed, 04 Aug 2021 15:34:22 +0000
Message-ID: <132643.rc682730553@nixpkgs.nixlore.dev>
In-Reply-To: <132643.rc682717093@nixpkgs.nixlore.dev>
References: <132643@nixpkgs.nixlore.dev> <132643.rc682717093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132643#discussion_r682730553
X-GitHub-Login: primeos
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

This is simply copied from `llvmPackages_git`, the actual changes are in the second commit. I have a TODO above to look for other missing patches that weren't applied to `llvmPackages_git`, unfortunately there might be quite a few (#123551 is one of them). If you have time to help with this that would be very welcome. If not I'll try my best to forward port the missing patches to llvmPackages_git and llvmPackages_13.
