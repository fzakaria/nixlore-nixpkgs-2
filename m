From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eukleides: Fix build, expose tex package
Date: Sun, 09 May 2021 14:19:43 +0000
Message-ID: <122322.rc628896977@nixpkgs.nixlore.dev>
In-Reply-To: <122322.patch.06e7dc2f436d@nixpkgs.nixlore.dev>
References: <122322@nixpkgs.nixlore.dev> <122322.patch.06e7dc2f436d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122322#discussion_r628896977
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/eukleides/default.nix b/pkgs/applications/science/math/eukleides/default.nix
> @@ -1,26 +1,43 @@
> [...]
> +  buildInputs = [ texinfo readline texLive ];
> +
> +  preConfigure = ''
> +    sed -i 's/ginstall-info/install-info/g' doc/Makefile
> +    sed -i '/mktexlsr 2> \/dev\/null/d' Makefile
> +  '';
> +
> +  installPhase = ''

Per comment above, I would not change `installPhase`.
