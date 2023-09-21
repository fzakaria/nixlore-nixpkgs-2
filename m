From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: flatten nested conditionals in libgcc.nix
Date: Thu, 21 Sep 2023 07:11:01 +0000
Message-ID: <228602.rc1332577584@nixpkgs.nixlore.dev>
In-Reply-To: <228602.patch.ac980bb01de0@nixpkgs.nixlore.dev>
References: <228602@nixpkgs.nixlore.dev> <228602.patch.ac980bb01de0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228602#discussion_r1332577584
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/common/libgcc.nix b/pkgs/development/compilers/gcc/common/libgcc.nix
> @@ -90,7 +90,11 @@ in
> [...]
> -    + ''
> +    + lib.optionalString enableLibGccOutput ''
>        patchelf --set-rpath "" $libgcc/lib/libgcc_s.so.1
> -    '');
> +    ''
> +    # no-op, to prevent the empty string from being removed from the environment.
> +    + ''
> +      true

this causes the rebuilds
