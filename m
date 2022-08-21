From: "ehllie" <ehllie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ante: init at unstable-2022-08-22
Date: Sun, 21 Aug 2022 08:57:16 +0000
Message-ID: <187607.rc950811602@nixpkgs.nixlore.dev>
In-Reply-To: <187607.rc950776710@nixpkgs.nixlore.dev>
References: <187607@nixpkgs.nixlore.dev> <187607.rc950776710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187607#discussion_r950811602
X-GitHub-Login: ehllie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ante/default.nix b/pkgs/development/compilers/ante/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +      major = lib.versions.major llvmPackages_13.llvm.version;
> +      minor = lib.versions.minor llvmPackages_13.llvm.version;
> +      llvm-sys-ver = "${major}${builtins.substring 0 1 minor}";
> +    in
> +    ''
> +      export LLVM_SYS_${llvm-sys-ver}_PREFIX=${llvmPackages_13.llvm.dev}
> +      export ANTE_STDLIB_DIR=$out/lib;
> +      export RUST_BACKTRACE=1

No, I forgot to remove it after debugging build errors.
