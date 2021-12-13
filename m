From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sublime4: add libcurl to application library path
Date: Mon, 13 Dec 2021 16:28:49 +0000
Message-ID: <150471.rc767919989@nixpkgs.nixlore.dev>
In-Reply-To: <150471.rc767732133@nixpkgs.nixlore.dev>
References: <150471@nixpkgs.nixlore.dev> <150471.rc767732133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150471#discussion_r767919989
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/sublime/4/common.nix b/pkgs/applications/editors/sublime/4/common.nix
> @@ -23,7 +23,7 @@ let
>      "x86_64-linux" = "x64";
>    }.${stdenv.hostPlatform.system};
>  
> -  libPath = lib.makeLibraryPath [ xorg.libX11 xorg.libXtst glib libglvnd openssl gtk3 cairo pango ];
> +  libPath = lib.makeLibraryPath [ xorg.libX11 xorg.libXtst glib libglvnd openssl gtk3 cairo pango curl.out ];

right thanks @jtojnar I expected something like this would be the case. Anyway this is one more reason to use just `curl` otherwise build of this will break once we fix curl to put shared object to lib rather than out.
