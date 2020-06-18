From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-vm-tools: fix build
Date: Thu, 18 Jun 2020 00:35:26 +0000
Message-ID: <90626.rc441905378@nixpkgs.nixlore.dev>
In-Reply-To: <90626.patch.94e7fdf439ad@nixpkgs.nixlore.dev>
References: <90626@nixpkgs.nixlore.dev> <90626.patch.94e7fdf439ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90626#discussion_r441905378
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/open-vm-tools/default.nix b/pkgs/applications/virtualization/open-vm-tools/default.nix
> @@ -21,9 +22,9 @@ stdenv.mkDerivation rec {
>  
>    nativeBuildInputs = [ autoreconfHook makeWrapper pkgconfig ];
>    buildInputs = [ fuse glib icu libdnet libmspack openssl pam procps xercesc ]
> -      ++ lib.optionals withX [ gtk3 gtkmm3 libX11 libXext libXinerama libXi libXrender libXrandr libXtst ];
> +      ++ lib.optionals withX [ gdk-pixbuf-xlib gtk3 gtkmm3 libX11 libXext libXinerama libXi libXrender libXrandr libXtst ];
>  
> -  patches = [ ./recognize_nixos.patch ];
> +  patches = [ ./recognize_nixos.patch ./find_gdk_pixbuf_xlib.patch ];

can reference your upstream patch https://github.com/vmware/open-vm-tools/pull/438 in a comment?
