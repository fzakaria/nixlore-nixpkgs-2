From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cctools-llvm: init at 11.1.0-973.0.1
Date: Fri, 02 Jun 2023 22:05:43 +0000
Message-ID: <234859.rc1214885731@nixpkgs.nixlore.dev>
In-Reply-To: <234859.patch.df7487ff174e@nixpkgs.nixlore.dev>
References: <234859@nixpkgs.nixlore.dev> <234859.patch.df7487ff174e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234859#discussion_r1214885731
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/cctools/llvm.nix b/pkgs/os-specific/darwin/cctools/llvm.nix
> @@ -0,0 +1,89 @@
> [...]
> +    # Use the clang-integrated assembler instead of using `as` from cctools.
> +    makeWrapper "${lib.getBin llvmPackages.clang-unwrapped}/bin/clang" "$out/bin/${targetPrefix}as" \
> +      --add-flags "-x assembler -integrated-as -c"
> +
> +    ln -s "${lib.getBin llvmPackages.bintools-unwrapped}/bin/llvm-ar" "$out/bin/${targetPrefix}ar"
> +
> +    for tool in ${toString llvm_bins}; do
> +      llvmTool=''${tool/_/-}

May be just me and a minor nitpick, so feel free to ignore. I feel like the translation would be a bit clearer the other way around. Have `llvm_bins` list the names that are actually included with LLVM and map to the cctools name we're aliasing it as?
