From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xlogo: init at 1.0.5
Date: Wed, 15 Jun 2022 14:02:47 +0000
Message-ID: <177746.rc898025128@nixpkgs.nixlore.dev>
In-Reply-To: <177746.patch.c07011d3c01a@nixpkgs.nixlore.dev>
References: <177746@nixpkgs.nixlore.dev> <177746.patch.c07011d3c01a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177746#discussion_r898025128
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/xlogo/default.nix b/pkgs/tools/X11/xlogo/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    repo = "xlogo";
> +    rev = "refs/tags/xlogo-${version}";
> +    hash = "sha256-AyNFzRZtbCKkGacBCaGZZkLRTAGq5TrA2OXGqwoKq24=";
> +  };
> +
> +  nativeBuildInputs = [ xorg-autoconf autoreconfHook pkg-config ];
> +  configureFlags = [ "--with-appdefaultdir=$out/share/X11/app-defaults" ];
> +  buildInputs = [ xorg.libX11 xorg.libXext xorg.libSM xorg.libXmu xorg.libXaw xorg.libXt ];

```suggestion
  nativeBuildInputs = [ xorg-autoconf autoreconfHook pkg-config ];

  configureFlags = [ "--with-appdefaultdir=$out/share/X11/app-defaults" ];

  buildInputs = [ xorg.libX11 xorg.libXext xorg.libSM xorg.libXmu xorg.libXaw xorg.libXt ];
```
