From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zettlr: 1.7.5 -> 1.8.7
Date: Wed, 30 Dec 2020 19:50:30 +0000
Message-ID: <106074.rc550308918@nixpkgs.nixlore.dev>
In-Reply-To: <106074.rc550287054@nixpkgs.nixlore.dev>
References: <106074@nixpkgs.nixlore.dev> <106074.rc550287054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106074#discussion_r550308918
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/zettlr/default.nix b/pkgs/applications/misc/zettlr/default.nix
> @@ -1,13 +1,16 @@
> -{ appimageTools, lib, fetchurl, gtk3, gsettings-desktop-schemas}:
> +{ appimageTools, lib, fetchurl, gtk3, gsettings-desktop-schemas
> +, texlive, pandoc, pandoc-citeproc, corefonts
> +, fonts ? [ corefonts ]

@SuperSandro2000 I'm not happy with it either, but it seems like the appimage runs in some kind of chroot or sandbox and doesn't finde any system fonts. I'd be happy to adjust this PR if somebody tells me how that could be achieved for `appImageTools` (I really only wanted to bump this package, never used appImageTools before).
