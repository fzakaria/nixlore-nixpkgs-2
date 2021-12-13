From: "zookatron" <zookatron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sublime4: add libcurl to application library path
Date: Mon, 13 Dec 2021 15:05:41 +0000
Message-ID: <150471.rc767841856@nixpkgs.nixlore.dev>
In-Reply-To: <150471.rc767732133@nixpkgs.nixlore.dev>
References: <150471@nixpkgs.nixlore.dev> <150471.rc767732133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150471#discussion_r767841856
X-GitHub-Login: zookatron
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

Hi @turboMaCk, I already had this discussion with SuperSandro2000 here: https://github.com/NixOS/nixpkgs/pull/146934#pullrequestreview-819459216 I already tried all of the curl package's outputs and only curl.out has the library files in them. If there is some way of doing this that wasn't already discussed in that thread please let me know.
