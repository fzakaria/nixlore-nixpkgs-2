From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_libxml2:_2.9.14_=E2=86=92_2.10.0?=
Date: Fri, 19 Aug 2022 19:55:01 +0000
Message-ID: <187204.c1221045794@nixpkgs.nixlore.dev>
In-Reply-To: <187204@nixpkgs.nixlore.dev>
References: <187204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187204#issuecomment-1221045794
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Relevant source code:
- https://gitlab.gnome.org/GNOME/libxml2/-/blob/d54f829ff7aed095668547705f32bb9c7545b67e/parserInternals.c#L1131

- https://github.com/postgres/postgres/blob/3097bde7dd1d9e7b1127b24935e70ca4609e22b2/src/test/regress/sql/xml.sql#L68
- https://github.com/postgres/postgres/blob/3097bde7dd1d9e7b1127b24935e70ca4609e22b2/src/backend/utils/adt/xml.c#L756

Managed to create a repro:
```nix
with import <nixpkgs> { };
with pkgs;

let
  testSrc = writeText "test.c" ''
    #include <libxml/chvalid.h>
    #include <libxml/parser.h>
    #include <libxml/parserInternals.h>
    #include <libxml/tree.h>
    #include <libxml/uri.h>
    #include <libxml/xmlerror.h>
    #include <libxml/xmlversion.h>
    #include <libxml/xmlwriter.h>
    #include <libxml/xpath.h>
    #include <libxml/xpathInternals.h>


    int main(int argc, char const *argv[]) {
        xmlChar *string = "<undefinedentity>&idontexist;</undefinedentity>";
        xmlParserCtxtPtr ctxt = NULL;
        xmlDocPtr doc = NULL;

        xmlInitParser();

        ctxt = xmlNewParserCtxt();
        if (ctxt == NULL) {
            printf("could not allocate parser context\n");
        }

        doc = xmlCtxtReadDoc(ctxt, string, NULL, "UTF-8", XML_PARSE_NOENT);
        if (doc == NULL)
        {
            printf("invalid XML content\n");
        }

        return 0;
    }
  '';
in runCommand "libxml2-collate-test" {
    buildInputs = [ libxml2 pkg-config gcc ];
  } ''
    cc \
      $(pkg-config --cflags libxml-2.0) \
      $(pkg-config --libs libxml-2.0) \
      ${testSrc} -o test

    mkdir -p $out
    mv test $out/test

    env -i $out/test 2>&1 | grep "static memory buffer doesn't support encoding" || exit 0 && exit 1
  ''
```
