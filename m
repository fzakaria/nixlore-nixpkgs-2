From: "sei40kr" <sei40kr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nwg-drawer: 0.1.11 -> 0.2.8
Date: Thu, 10 Mar 2022 13:13:52 +0000
Message-ID: <155123.rc823704081@nixpkgs.nixlore.dev>
In-Reply-To: <155123.patch.5f531579af58@nixpkgs.nixlore.dev>
References: <155123@nixpkgs.nixlore.dev> <155123.patch.5f531579af58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155123#discussion_r823704081
X-GitHub-Login: sei40kr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/nwg-drawer/default.nix b/pkgs/applications/misc/nwg-drawer/default.nix
> @@ -1,29 +1,43 @@
> [...]
> +    mkdir -p $out/share/nwg-drawer
> +    cp -r desktop-directories drawer.css $out/share/nwg-drawer
> +  '';
>  
> -  buildInputs = [ cairo gobject-introspection gtk3 gtk-layer-shell ];
> +  preFixup = ''
> +    gappsWrapperArgs+=(
> +      --prefix PATH : ${xdg-utils}/bin

nwg-drawer needs `xdg-open`, so I added it.
