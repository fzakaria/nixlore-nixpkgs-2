From: "sableseyler" <sableseyler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] terra: Update, CUDA support, and LLVM split-outputs fix
Date: Thu, 17 Jun 2021 18:03:54 +0000
Message-ID: <125896.rc653816251@nixpkgs.nixlore.dev>
In-Reply-To: <125896.rc646981951@nixpkgs.nixlore.dev>
References: <125896@nixpkgs.nixlore.dev> <125896.rc646981951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125896#discussion_r653816251
X-GitHub-Login: sableseyler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/terra/default.nix b/pkgs/development/compilers/terra/default.nix
> @@ -1,68 +1,87 @@
> [...]
>  
> -  patches = [ ./nix-cflags.patch ];
> -  postPatch = ''
> -    substituteInPlace Makefile \
> -      --replace '-lcurses' '-lncurses'
> +  patches = [
> +    # Should be removed as https://github.com/terralang/terra/pull/496 get merged and released.
> +    ./get-compiler-from-envvar-fix-cpu-detection.patch

Had a local fix for this and was just waiting to push it until I could also push the CMakeFlag override for `CLANG_RESOURCE_DIR`.
