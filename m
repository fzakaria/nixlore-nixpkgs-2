From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sublime4: add libcurl to application library path
Date: Mon, 13 Dec 2021 16:11:01 +0000
Message-ID: <150471.rc767903744@nixpkgs.nixlore.dev>
In-Reply-To: <150471.rc767732133@nixpkgs.nixlore.dev>
References: <150471@nixpkgs.nixlore.dev> <150471.rc767732133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150471#discussion_r767903744
X-GitHub-Login: jtojnar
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

`lib.makeLibraryPath` will try `lib` output if not explicitly specified, and fall back on `out` if that fails:

https://github.com/NixOS/nixpkgs/blob/7fd3e067cd2929e1c0b59287b5b799ad7450f59d/lib/attrsets.nix#L490-L491
