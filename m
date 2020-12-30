From: "tfmoraes" <tfmoraes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zettlr: 1.7.5 -> 1.8.7
Date: Wed, 30 Dec 2020 18:47:14 +0000
Message-ID: <106074.rc550291917@nixpkgs.nixlore.dev>
In-Reply-To: <106074.rc550287054@nixpkgs.nixlore.dev>
References: <106074@nixpkgs.nixlore.dev> <106074.rc550287054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106074#discussion_r550291917
X-GitHub-Login: tfmoraes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/zettlr/default.nix b/pkgs/applications/misc/zettlr/default.nix
> @@ -1,13 +1,16 @@
> -{ appimageTools, lib, fetchurl, gtk3, gsettings-desktop-schemas}:
> +{ appimageTools, lib, fetchurl, gtk3, gsettings-desktop-schemas
> +, texlive, pandoc, pandoc-citeproc, corefonts
> +, fonts ? [ corefonts ]

Yes. And `core-fonts` is because when  Zettlr exports to PDF it sets a font not available inside the AppImage environment that NixOS create.
