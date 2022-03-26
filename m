From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Remove Python2 dependencies from nixos/gnome
Date: Sat, 26 Mar 2022 20:24:32 +0000
Message-ID: <165868.rc835808177@nixpkgs.nixlore.dev>
In-Reply-To: <165868.rc835807728@nixpkgs.nixlore.dev>
References: <165868@nixpkgs.nixlore.dev> <165868.rc835807728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165868#discussion_r835808177
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/core/gnome-keyring/default.nix b/pkgs/desktops/gnome/core/gnome-keyring/default.nix
> @@ -51,8 +51,7 @@ stdenv.mkDerivation rec {
>      p11-kit
>    ];
>  
> -  # In 3.20.1, tests do not support Python 3
> -  checkInputs = [ dbus python2 ];
> +  checkInputs = [ dbus python3 ];

It might still be passed as `checkInputs` environment variable (unless explicitly filtered out), just not appended to `nativeBuildInputs`. **Edit:** They are removed so not sure what is happening: https://github.com/NixOS/nixpkgs/blob/1e32d28824ccdaf171f8044478bbb5ad8f042aaa/pkgs/stdenv/generic/make-derivation.nix#L198-L200
