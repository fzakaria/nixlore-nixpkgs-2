From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Remove Python2 dependencies from nixos/gnome
Date: Sat, 26 Mar 2022 20:22:16 +0000
Message-ID: <165868.rc835807976@nixpkgs.nixlore.dev>
In-Reply-To: <165868.rc835807728@nixpkgs.nixlore.dev>
References: <165868@nixpkgs.nixlore.dev> <165868.rc835807728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165868#discussion_r835807976
X-GitHub-Login: fabianhjr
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

What I do remember though is that I changed the top-level/all-packages `python2 = python27` to `python2 = throw "gotcha"` in a local copy yesterday to find everything that did use python2 in my NixOS configuration and this did come up.
