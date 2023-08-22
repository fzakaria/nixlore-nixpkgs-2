From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] xmedcon : proposals for nix systems without gnome
Date: Tue, 22 Aug 2023 18:43:19 +0000
Message-ID: <250800.rc1302053430@nixpkgs.nixlore.dev>
In-Reply-To: <250800.patch.6c3de70a1738@nixpkgs.nixlore.dev>
References: <250800@nixpkgs.nixlore.dev> <250800.patch.6c3de70a1738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250800#discussion_r1302053430
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/medicine/xmedcon/default.nix b/pkgs/applications/science/medicine/xmedcon/default.nix
> @@ -24,11 +26,15 @@ stdenv.mkDerivation rec {
>      zlib
>    ];
>  
> -  nativeBuildInputs = [ pkg-config ];
> +  nativeBuildInputs = [ pkg-config wrapGAppsHook ];
> +
> +  shellHook = ''

I don't think we set shellHook anywhere in nixpkgs, and I don't think we patch in random icon themes either. These are usually picked up ambiently from the environment, so I'd skip that part.
