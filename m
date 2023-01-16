From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] llvmPackages_15: init at `15.0.7`
Date: Mon, 16 Jan 2023 00:29:05 +0000
Message-ID: <194634.rc1070723936@nixpkgs.nixlore.dev>
In-Reply-To: <194634.rc999829893@nixpkgs.nixlore.dev>
References: <194634@nixpkgs.nixlore.dev> <194634.rc999829893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194634#discussion_r1070723936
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

Apologies; this should be fixed in 735660541acd064081c6dc9c7e6ef99ab3cd6846; @misuzu can you please try again?
