From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_13: init at 13.0.0-rc1
Date: Wed, 04 Aug 2021 14:03:54 +0000
Message-ID: <132643.rc682647954@nixpkgs.nixlore.dev>
In-Reply-To: <132643.rc682552295@nixpkgs.nixlore.dev>
References: <132643@nixpkgs.nixlore.dev> <132643.rc682552295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132643#discussion_r682647954
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/13/default.nix b/pkgs/development/compilers/llvm/13/default.nix
> @@ -0,0 +1,268 @@
> [...]
> +
> +    libclang = callPackage ./clang {
> +      inherit llvm_meta;
> +    };
> +
> +    clang-unwrapped = tools.libclang.out // { outputUnspecified = true; };
> +
> +    # disabled until recommonmark supports sphinx 3

Seems to work now (with Sphinx 4) but `lldb-manpages` still fails for different reasons.
