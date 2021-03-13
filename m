From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] XA assembler
Date: Sat, 13 Mar 2021 13:06:28 +0000
Message-ID: <116137.rc593749125@nixpkgs.nixlore.dev>
In-Reply-To: <116137.patch.9ecaf3fd2ed7@nixpkgs.nixlore.dev>
References: <116137@nixpkgs.nixlore.dev> <116137.patch.9ecaf3fd2ed7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116137#discussion_r593749125
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/xa/dxa.nix b/pkgs/development/compilers/xa/dxa.nix
> @@ -0,0 +1,41 @@
> [...]
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  dontConfigure = true;
> +
> +  postPatch = ''
> +    sed -i \
> +        -e 's/^CC = gcc/CC = cc/' \
> +        Makefile

Can we replace this with substituteInPlace?
