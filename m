From: "ErikMcClure" <ErikMcClure@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] terra: Update, CUDA support, and LLVM split-outputs fix
Date: Sun, 13 Jun 2021 06:46:45 +0000
Message-ID: <125896.rc650478953@nixpkgs.nixlore.dev>
In-Reply-To: <125896.patch.c49d9adc385c@nixpkgs.nixlore.dev>
References: <125896@nixpkgs.nixlore.dev> <125896.patch.c49d9adc385c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125896#discussion_r650478953
X-GitHub-Login: ErikMcClure
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/terra/default.nix b/pkgs/development/compilers/terra/default.nix
> @@ -1,68 +1,87 @@
> [...]
> +    # Should be removed as https://github.com/terralang/terra/pull/496 get merged and released.
> +    ./get-compiler-from-envvar-fix-cpu-detection.patch
> +    ./nix-cflags.patch
> +    ./disable-luajit-file-download.patch
> +    ./nix-add-test-paths.patch
> +  ];
> +
> +  INCLUDE_PATH = "${llvmMerged}/lib/clang/10.0.1/include";

**DO NOT CHECK THIS IN**. This only serves the purpose of making all the tests pass *inside the test phase*, but attempting to use terra after it's built will always fail because these headers need to be embedded in terra using cmake. Otherwise, everyone trying to use terra would have to manually add `${llvmMerged}/lib/clang/10.0.1/include` to their INCLUDE_PATH variable, which is not what's supposed to happen. This must be fixed correctly by fixing the CLANG_RESOURCE_DIR issue.
