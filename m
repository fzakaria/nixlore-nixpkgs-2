From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] asciidoc: 8.6.9 -> 9.0.4
Date: Wed, 06 Jan 2021 10:05:40 +0000
Message-ID: <102398.rc552481684@nixpkgs.nixlore.dev>
In-Reply-To: <102398.rc521304823@nixpkgs.nixlore.dev>
References: <102398@nixpkgs.nixlore.dev> <102398.rc521304823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102398#discussion_r552481684
X-GitHub-Login: zimbatm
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

@dasJ does this need to be addressed still? I don't have enough context to judge.
