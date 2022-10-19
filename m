From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] llvmPackages_15: init at `15.0.7`
Date: Wed, 19 Oct 2022 19:27:22 +0000
Message-ID: <194634.rc999857257@nixpkgs.nixlore.dev>
In-Reply-To: <194634.rc999829893@nixpkgs.nixlore.dev>
References: <194634@nixpkgs.nixlore.dev> <194634.rc999829893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194634#discussion_r999857257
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

I think I'm missing some context here; I know that you dropped this patch from `llvmPackages_14` (https://github.com/NixOS/nixpkgs/pull/178328) but I'm fuzzy on what exactly was causing the error originally (#87419) and what changed in upstream to make this no longer required.
