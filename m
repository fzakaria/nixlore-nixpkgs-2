From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asciidoc: pass `SOURCE_DATE_EPOCH` to xsltproc
Date: Sun, 25 Sep 2022 19:56:40 +0000
Message-ID: <192743.rc979450618@nixpkgs.nixlore.dev>
In-Reply-To: <192743.patch.1e589865f7bb@nixpkgs.nixlore.dev>
References: <192743@nixpkgs.nixlore.dev> <192743.patch.1e589865f7bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192743#discussion_r979450618
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/asciidoc/default.nix b/pkgs/tools/typesetting/asciidoc/default.nix
> @@ -218,7 +218,7 @@ in python3.pkgs.buildPythonApplication rec {
>      # cannot find their neighbours (e.g. pdflatex doesn't find mktextfm).
>      # We can remove PATH= when those impurities are fixed.
>      # TODO: Is this still necessary when using texlive?
> -    sed -e "s|^ENV =.*|ENV = dict(XML_CATALOG_FILES='${docbook_xml_dtd_45}/xml/dtd/docbook/catalog.xml ${docbook_xsl_ns}/xml/xsl/docbook/catalog.xml ${docbook_xsl}/xml/xsl/docbook/catalog.xml', PATH='${lib.makeBinPath [ texlive coreutils gnused ]}')|" \
> +    sed -e "s|^ENV =.*|ENV = dict(XML_CATALOG_FILES='${docbook_xml_dtd_45}/xml/dtd/docbook/catalog.xml ${docbook_xsl_ns}/xml/xsl/docbook/catalog.xml ${docbook_xsl}/xml/xsl/docbook/catalog.xml', PATH='${lib.makeBinPath [ texlive coreutils gnused ]}', **(dict(filter(lambda v: v[0] == 'SOURCE_DATE_EPOCH', os.environ.items()))))|" \

This line is very long and should have been split somewhere convenient.
