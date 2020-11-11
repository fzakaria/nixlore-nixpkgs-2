From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] asciidoc: 8.6.9 -> 9.0.4
Date: Wed, 11 Nov 2020 11:58:42 +0000
Message-ID: <102398.c725383001@nixpkgs.nixlore.dev>
In-Reply-To: <102398@nixpkgs.nixlore.dev>
References: <102398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102398#issuecomment-725383001
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In that case, it would really be better to do a patch on a2x `fix-paths.patch` with `substituteAll`. See nixpkgs for examples (mostly gnome packaging or that actual file name mentioned)

Edit: How exactly does `a2x` work if we configure it with
```
ENV = dict(XML_CATALOG_FILES='${docbook_xml_dtd_45}/xml/dtd/docbook/catalog.xml ${docbook_xsl_ns}/xml/xsl/docbook/catalog.xml ${docbook_xsl}/xml/xsl/docbook/catalog.xml')
```

I see the description `converts Asciidoc text files to other file formats` with a switch
```
 -f FORMAT, --format=FORMAT
                        chunked, epub, htmlhelp, manpage, pdf, text, xhtml,
                        dvi, ps, tex, docbook
```

I would then think, does it matter what version of the docbook catalogs are used? Conversion between formats and being to distinguish the docbook version is probably needed (not familiar with the tool but I can imagine it being used to convert documentation in other projects builds even).
