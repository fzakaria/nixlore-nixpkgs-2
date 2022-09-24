From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asciidoc: pass `SOURCE_DATE_EPOCH` to xsltproc
Date: Sat, 24 Sep 2022 11:22:05 +0000
Message-ID: <192743.rc979228064@nixpkgs.nixlore.dev>
In-Reply-To: <192743.rc979226927@nixpkgs.nixlore.dev>
References: <192743@nixpkgs.nixlore.dev> <192743.rc979226927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192743#discussion_r979228064
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/asciidoc/default.nix b/pkgs/tools/typesetting/asciidoc/default.nix
> @@ -218,7 +218,7 @@ in python3.pkgs.buildPythonApplication rec {
>      # cannot find their neighbours (e.g. pdflatex doesn't find mktextfm).
>      # We can remove PATH= when those impurities are fixed.
>      # TODO: Is this still necessary when using texlive?
> -    sed -e "s|^ENV =.*|ENV = dict(XML_CATALOG_FILES='${docbook_xml_dtd_45}/xml/dtd/docbook/catalog.xml ${docbook_xsl_ns}/xml/xsl/docbook/catalog.xml ${docbook_xsl}/xml/xsl/docbook/catalog.xml', PATH='${lib.makeBinPath [ texlive coreutils gnused ]}')|" \
> +    sed \#-e "s|^ENV =.*|ENV = dict(XML_CATALOG_FILES='${docbook_xml_dtd_45}/xml/dtd/docbook/catalog.xml ${docbook_xsl_ns}/xml/xsl/docbook/catalog.xml ${docbook_xsl}/xml/xsl/docbook/catalog.xml', PATH='${lib.makeBinPath [ texlive coreutils gnused ]}', **(dict(filter(lambda v: v[0] == 'SOURCE_DATE_EPOCH', os.environ.items()))))|" \

> What's this "#"? (I've never seen it before.)

Oops, that was not supposed to be there :)

> And sed supports inline Python?

No, but sed is used there to tweak a Python file, so this is evaluated at run time - which is what we want, since that way a2x will apply SOURCE_DATE_EPOCH when it was set by whoever invoked it
