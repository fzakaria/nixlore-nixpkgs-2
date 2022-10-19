From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] llvmPackages_15: init at `15.0.7`
Date: Wed, 19 Oct 2022 19:28:39 +0000
Message-ID: <194634.rc999858238@nixpkgs.nixlore.dev>
In-Reply-To: <194634.rc999829893@nixpkgs.nixlore.dev>
References: <194634@nixpkgs.nixlore.dev> <194634.rc999829893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194634#discussion_r999858238
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/15/compiler-rt/default.nix b/pkgs/development/compilers/llvm/15/compiler-rt/default.nix
> @@ -0,0 +1,148 @@
> [...]
> +    ./X86-support-extension.patch # Add support for i486 i586 i686 by reusing i386 config
> +    ./gnu-install-dirs.patch
> +    # ld-wrapper dislikes `-rpath-link //nix/store`, so we normalize away the
> +    # extra `/`.
> +    ./normalize-var.patch
> +  ] # Prevent a compilation error on darwin
> +    ++ lib.optional stdenv.hostPlatform.isDarwin ./darwin-targetconditionals.patch
> +    ++ lib.optional stdenv.hostPlatform.isAarch32 ./armv7l.patch

I think updating this patch to apply is just a matter of tweaking a few line numbers but since this patch has already been dropped from `llvmPackages_14.compiler-rt` I'll remove it from here as well.

I intend to replace `llvmPackages_git` with a copy of `llvmPackages_15` in a follow up PR so I'm going to hold off on mirroring this change in `llvmPackages_git`.
