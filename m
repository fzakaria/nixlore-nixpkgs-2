From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packagekit: update to flakes branch
Date: Tue, 08 Feb 2022 17:58:01 +0000
Message-ID: <94055.rc801913132@nixpkgs.nixlore.dev>
In-Reply-To: <94055.patch.92a6ad8626eb@nixpkgs.nixlore.dev>
References: <94055@nixpkgs.nixlore.dev> <94055.patch.92a6ad8626eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94055#discussion_r801913132
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/packagekit/default.nix b/pkgs/tools/package-management/packagekit/default.nix
> @@ -1,60 +1,92 @@
> [...]
> -    [ sqlite boost ]
> -    ++ lib.optional enableNixBackend nix;
> -  nativeBuildInputs = [ vala intltool pkg-config autoreconfHook autoconf-archive gtk-doc ];
> -
> -  preAutoreconf = ''
> -    gtkdocize
> -    intltoolize
> +  postPatch = ''

Also would prefer having all the phases in the bottom, see https://discourse.nixos.org/t/document-attribute-ordering-in-package-expressions/4887.
