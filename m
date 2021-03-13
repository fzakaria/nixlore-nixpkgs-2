From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] XA assembler
Date: Sat, 13 Mar 2021 13:07:11 +0000
Message-ID: <116137.rc593749213@nixpkgs.nixlore.dev>
In-Reply-To: <116137.patch.7173fb6a775a@nixpkgs.nixlore.dev>
References: <116137@nixpkgs.nixlore.dev> <116137.patch.7173fb6a775a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116137#discussion_r593749213
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/xa/xa.nix b/pkgs/development/compilers/xa/xa.nix
> @@ -0,0 +1,52 @@
> [...]
> +  postPatch = ''
> +    sed -i \
> +        -e 's/DESTDIR/PREFIX/' \
> +        -e 's/^CC = gcc/CC = cc/' \
> +        -e 's/^LDD = gcc/LDD = ld/' \
> +        -e 's/^CFLAGS = -O2/CFLAGS ?=/' \
> +        -e 's/^LDFLAGS = -lc/LDFLAGS ?= -lc/' \
> +        Makefile

Can we replace this with substituteInPlace?
