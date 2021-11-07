From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] indent: fix static build
Date: Sun, 07 Nov 2021 14:57:45 +0000
Message-ID: <144957.rc744270878@nixpkgs.nixlore.dev>
In-Reply-To: <144957.rc744193966@nixpkgs.nixlore.dev>
References: <144957@nixpkgs.nixlore.dev> <144957.rc744193966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144957#discussion_r744270878
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/indent/default.nix b/pkgs/development/tools/misc/indent/default.nix
> @@ -10,14 +13,23 @@ stdenv.mkDerivation rec {
> [...]
>    patches = [ ./darwin.patch ];
> +  postPatch = ''
> +    sed -i 's/AC_AIX/AM_PROG_AR/' configure.ac
> +  '';
>  
> -  buildInputs = [ texinfo ];
> +  preConfigure = ''
> +    sed -i 's/AR = ar/AR = @AR@/' intl/Makefile.in

Thanks. I keep forgetting about cc.targetPrefix and keep reinventing the wheel.
