From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pscircle, template-glib: move meson to nativeBuildInputs
Date: Thu, 31 Mar 2022 08:50:06 +0000
Message-ID: <166511.rc839343355@nixpkgs.nixlore.dev>
In-Reply-To: <166511.patch.ff73ea1c8f25@nixpkgs.nixlore.dev>
References: <166511@nixpkgs.nixlore.dev> <166511.patch.ff73ea1c8f25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166511#discussion_r839343355
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/template-glib/default.nix b/pkgs/development/libraries/template-glib/default.nix
> @@ -13,8 +13,8 @@ stdenv.mkDerivation {
>      sha256 = "nsm3HgTU9csU91XveQYxzQtFwGA+Ecg2/Hz9niaM0Ho=";
>    };
>  
> -  buildInputs = [ meson ninja pkg-config gettext flex bison vala glib gtk-doc docbook_xsl docbook_xml_dtd_43 ];
> -  nativeBuildInputs = [ glib gobject-introspection ];
> +  buildInputs = [ ninja pkg-config gettext flex bison vala glib gtk-doc docbook_xsl docbook_xml_dtd_43 ];
> +  nativeBuildInputs = [ glib gobject-introspection meson ];

Here it looks like `nativeBuildInputs` and `buildInputs` are swapped. With the exception of `gobject-introspection` that belongs to `nativeBuildInputs`.
