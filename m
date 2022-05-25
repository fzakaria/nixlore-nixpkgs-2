From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] leocad: 21.03 -> 21.06 + library update + povray functionality
Date: Wed, 25 May 2022 21:38:21 +0000
Message-ID: <140814.rc882136487@nixpkgs.nixlore.dev>
In-Reply-To: <140814.rc881051280@nixpkgs.nixlore.dev>
References: <140814@nixpkgs.nixlore.dev> <140814.rc881051280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140814#discussion_r882136487
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/leocad/default.nix b/pkgs/applications/graphics/leocad/default.nix
> @@ -14,26 +15,34 @@ set the variable LEOCAD_LIB=/path/to/libs/ or use option -l /path/to/libs/
> [...]
>  
> +  propagatedBuildInputs = [ povray ];
> +
> +  patches = [ ./6e7dd2c7-povray.patch ];
> +
> +  postPatch = ''
> +    substituteInPlace qt/lc_renderdialog.cpp --replace "@@NIX_POVRAY_PATH@@" "${povray}/bin/povray"
> +  '';

Please also remove the hash from the patch file
