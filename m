From: "jnetod" <jnetod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] terra: Update, CUDA support, and LLVM split-outputs fix
Date: Mon, 07 Jun 2021 22:26:14 +0000
Message-ID: <125896.rc646981201@nixpkgs.nixlore.dev>
In-Reply-To: <125896.patch.c49d9adc385c@nixpkgs.nixlore.dev>
References: <125896@nixpkgs.nixlore.dev> <125896.patch.c49d9adc385c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125896#discussion_r646981201
X-GitHub-Login: jnetod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/terra/default.nix b/pkgs/development/compilers/terra/default.nix
> @@ -1,68 +1,87 @@
> [...]
> -  nativeBuildInputs = [ lua ];
> -  buildInputs = with llvmPackages; [ llvm clang-unwrapped ncurses ];
> +  nativeBuildInputs = [ cmake ];
> +  buildInputs = [ llvmMerged ncurses libxml2 ] ++ lib.optional enableCUDA cuda;
> +
> +  cmakeFlags = [
> +    "-DHAS_TERRA_VERSION=0"
> +    "-DTERRA_VERSION=${src.rev}"

```suggestion
    "-DTERRA_VERSION=${version}"
```
