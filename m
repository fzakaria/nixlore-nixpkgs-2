From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] emacs: Make gccemacs build on darwin
Date: Thu, 27 Aug 2020 03:54:06 +0000
Message-ID: <94637.rc478065478@nixpkgs.nixlore.dev>
In-Reply-To: <94637.patch.41e34e76d880@nixpkgs.nixlore.dev>
References: <94637@nixpkgs.nixlore.dev> <94637.patch.41e34e76d880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94637#discussion_r478065478
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/common/pre-configure.nix b/pkgs/development/compilers/gcc/common/pre-configure.nix
> @@ -49,3 +49,11 @@ lib.optionalString (hostPlatform.isSunOS && hostPlatform.is64bit) ''
> [...]
>    export ac_cv_func_aligned_alloc=no
>  ''
> +
> +# In order to properly install on macOS Catalina, strip(1) upon
> +# installation must not remove external symbols, otherwise the install
> +# step errors with "symbols referenced by indirect symbol table
> +# entries that can't be stripped".
> ++ lib.optionalString (hostPlatform.isDarwin) ''

Can we make this conditional on langJit?
