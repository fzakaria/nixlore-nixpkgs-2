From: "vaibhavsagar" <vaibhavsagar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell.compiler.ghc98: init at 9.8.1
Date: Thu, 12 Oct 2023 03:48:52 +0000
Message-ID: <260138.rc1356025824@nixpkgs.nixlore.dev>
In-Reply-To: <260138.patch.4d4312512686@nixpkgs.nixlore.dev>
References: <260138@nixpkgs.nixlore.dev> <260138.patch.4d4312512686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260138#discussion_r1356025824
X-GitHub-Login: vaibhavsagar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/9.4.7-binary.nix b/pkgs/development/compilers/ghc/9.4.7-binary.nix
> @@ -0,0 +1,436 @@
> [...]
> +    # legal reasons (retaining the legal notices etc)
> +    # As a last resort we could unpack the docs separately and symlink them in.
> +    # They're in $out/share/{doc,man}.
> +  ''
> +  # Recache package db which needs to happen for Hadrian bindists
> +  # where we modify the package db before installing
> +  + ''
> +    package_db=("$out"/lib/ghc-*/lib/package.conf.d)

This double `/lib` nesting is pretty gross, I don't know if we can avoid it somehow.
