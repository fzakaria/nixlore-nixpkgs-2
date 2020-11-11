From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] asciidoc: 8.6.9 -> 9.0.4
Date: Wed, 11 Nov 2020 11:51:28 +0000
Message-ID: <102398.rc521304823@nixpkgs.nixlore.dev>
In-Reply-To: <102398.patch.40a4744493bc@nixpkgs.nixlore.dev>
References: <102398@nixpkgs.nixlore.dev> <102398.patch.40a4744493bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102398#discussion_r521304823
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/asciidoc/default.nix b/pkgs/tools/typesetting/asciidoc/default.nix
> @@ -249,11 +254,13 @@ stdenv.mkDerivation rec {
> [...]
>          -i a2x.py
> -  '' + ''
> -    for n in $(find "$out" . -name \*.py); do
> -      sed -i -e "s,^#![[:space:]]*.*/bin/env python,#!${python2}/bin/python,g" "$n"
> -      chmod +x "$n"
> -    done
> +  '' else ''
> +    sed -e "s|^ENV =.*|ENV = dict(XML_CATALOG_FILES='${docbook_xml_dtd_45}/xml/dtd/docbook/catalog.xml ${docbook_xsl_ns}/xml/xsl/docbook/catalog.xml ${docbook_xsl}/xml/xsl/docbook/catalog.xml')|" \

this first bit here shouldn't be needed. if the docbook dependencies are added to nativeBuildInputs you will have the setup hook `findXMLCatalogs` which will set this appropriately.
