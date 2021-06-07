From: "jnetod" <jnetod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] terra: Update, CUDA support, and LLVM split-outputs fix
Date: Mon, 07 Jun 2021 22:31:42 +0000
Message-ID: <125896.rc646983756@nixpkgs.nixlore.dev>
In-Reply-To: <125896.rc646982099@nixpkgs.nixlore.dev>
References: <125896@nixpkgs.nixlore.dev> <125896.rc646982099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125896#discussion_r646983756
X-GitHub-Login: jnetod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/terra/default.nix b/pkgs/development/compilers/terra/default.nix
> @@ -1,68 +1,87 @@
> [...]
> -  postPatch = ''
> -    substituteInPlace Makefile \
> -      --replace '-lcurses' '-lncurses'
> +  patches = [
> +    # Should be removed as https://github.com/terralang/terra/pull/496 get merged and released.
> +    ./get-compiler-from-envvar-fix-cpu-detection.patch
> +    ./nix-cflags.patch
> +    ./disable-luajit-file-download.patch

This patch is too simple, `sed` will do.
