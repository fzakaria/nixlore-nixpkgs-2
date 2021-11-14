From: "radhus" <radhus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] xen: add 4.15 version
Date: Sun, 14 Nov 2021 19:50:34 +0000
Message-ID: <121513.rc748900021@nixpkgs.nixlore.dev>
In-Reply-To: <121513.rc748881839@nixpkgs.nixlore.dev>
References: <121513@nixpkgs.nixlore.dev> <121513.rc748881839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121513#discussion_r748900021
X-GitHub-Login: radhus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/xen/generic.nix b/pkgs/applications/virtualization/xen/generic.nix
> @@ -4,20 +4,18 @@ config:
>  # Xen
>  , bison, bzip2, checkpolicy, dev86, figlet, flex, gettext, glib
>  , acpica-tools, libaio, libiconv, libuuid, ncurses, openssl, perl
> -, python2Packages
> -# python2Packages.python
>  , xz, yajl, zlib
> +, pythonPackages

This `pythonPackages` variable should be an argument passed in from either `4.10.nix` (where it is set to `python2Packages`) or `4.15.nix` (where it  is set to `python3Packages`). Maybe I could rename the variable to make that more clear?
