From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] llvmPackages_15: init at `15.0.7`
Date: Tue, 01 Nov 2022 11:44:46 +0000
Message-ID: <194634.rc1010341621@nixpkgs.nixlore.dev>
In-Reply-To: <194634.rc999829893@nixpkgs.nixlore.dev>
References: <194634@nixpkgs.nixlore.dev> <194634.rc999829893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194634#discussion_r1010341621
X-GitHub-Login: Ericson2314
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

@rrbutani It shows up when compiling for weird arms. Like `arm6m` or `arm8m` if I am not mistaken.
