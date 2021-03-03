From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Cleanups
Date: Wed, 03 Mar 2021 19:31:07 +0000
Message-ID: <114932.rc586719096@nixpkgs.nixlore.dev>
In-Reply-To: <114932.rc586101737@nixpkgs.nixlore.dev>
References: <114932@nixpkgs.nixlore.dev> <114932.rc586101737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114932#discussion_r586719096
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/sawfish/default.nix b/pkgs/applications/window-managers/sawfish/default.nix
> @@ -26,13 +27,27 @@ stdenv.mkDerivation rec {
> [...]
> +    libICE
> +    libSM
> +    libXinerama
> +    libXrandr
> +    libXtst
> +    pango
> +    rep-gtk
> +  ];

That means that rep is missing in either nativeBuildInputs or buildInputs and won't work when cross compiling.
