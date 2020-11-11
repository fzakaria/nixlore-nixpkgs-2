From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] asciidoc: 8.6.9 -> 9.0.4
Date: Wed, 11 Nov 2020 11:51:54 +0000
Message-ID: <102398.rc521305091@nixpkgs.nixlore.dev>
In-Reply-To: <102398.patch.40a4744493bc@nixpkgs.nixlore.dev>
References: <102398@nixpkgs.nixlore.dev> <102398.patch.40a4744493bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102398#discussion_r521305091
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/asciidoc/default.nix b/pkgs/tools/typesetting/asciidoc/default.nix
> @@ -249,11 +254,13 @@ stdenv.mkDerivation rec {
> [...]
> -    for n in $(find "$out" . -name \*.py); do
> -      sed -i -e "s,^#![[:space:]]*.*/bin/env python,#!${python2}/bin/python,g" "$n"
> -      chmod +x "$n"
> -    done
> +  '' else ''
> +    sed -e "s|^ENV =.*|ENV = dict(XML_CATALOG_FILES='${docbook_xml_dtd_45}/xml/dtd/docbook/catalog.xml ${docbook_xsl_ns}/xml/xsl/docbook/catalog.xml ${docbook_xsl}/xml/xsl/docbook/catalog.xml')|" \
> +        -e "s|^XSLTPROC =.*|XSLTPROC = '${libxslt.bin}/bin/xsltproc'|" \
> +        -e "s|^XMLLINT =.*|XMLLINT = '${libxml2.bin}/bin/xmllint'|" \

From looking at the a2x.py it just wants these in PATH. So I think also, these programs being in nativeBuildInputs should be enough?
