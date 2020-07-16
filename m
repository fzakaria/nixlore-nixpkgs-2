From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vala doesn't cross-compile
Date: Thu, 16 Jul 2020 12:12:29 +0000
Message-ID: <93248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93248
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Build failures**

Tested based on `nixos-unstable` (`c71518e75bf067fb639d44264fdd8cf80f53d75a`).

`nix-build -A pkgsCross.aarch64-multiplatform.vala` fails with:
```
Making all in libvaladoc
make[2]: Entering directory '/build/vala-0.48.1/libvaladoc'
  VALAC  doclet.vala errorreporter.vala filehelper.vala moduleloader.vala settings.vala markupwriter.vala gtkdocmarkupwriter.vala devhelp-markupwriter.vala ctyperesolver.vala gtkdocrenderer.vala documentation/commentscanner.vala documentation/documentation.vala documentation/documentationparser.vala documentation/wiki.vala documentation/wikiscanner.vala documentation/gtkdoccommentparser.vala documentation/gtkdoccommentscanner.vala documentation/gtkdocmarkdownparser.vala documentation/gtkdocmarkdownscanner.vala documentation/importerhelper.vala documentation/girmetadata.vala importer/documentationimporter.vala importer/valadocdocumentationimporter.vala importer/valadocdocumentationimporterscanner.vala importer/girdocumentationimporter.vala importer/internalidregistrar.vala api/sourcecomment.vala api/girsourcecomment.vala api/attribute.vala api/array.vala api/callable.vala api/childsymbolregistrar.vala api/class.vala api/constant.vala api/delegate.vala api/enum.vala api/enumvalue.vala api/errorcode.vala api/errordomain.vala api/field.vala api/interface.vala api/item.vala api/method.vala api/namespace.vala api/node.vala api/nodetype.vala api/ownership.vala api/package.vala api/parameter.vala api/pointer.vala api/property.vala api/propertyaccessor.vala api/signal.vala api/signaturebuilder.vala api/sourcefile.vala api/struct.vala api/symbol.vala api/tree.vala api/typeparameter.vala api/typereference.vala api/typesymbol.vala api/visitor.vala content/block.vala content/blockcontent.vala content/comment.vala content/contentfactory.vala content/contentelement.vala content/contentrenderer.vala content/contentvisitor.vala content/embedded.vala content/headline.vala content/inline.vala content/inlinetaglet.vala content/inlinecontent.vala content/wikilink.vala content/link.vala content/list.vala content/listitem.vala content/page.vala content/paragraph.vala content/warning.vala content/note.vala content/resourcelocator.vala content/run.vala content/sourcecode.vala content/styleattributes.vala content/symbollink.vala content/table.vala content/tablecell.vala content/tablerow.vala content/taglet.vala content/text.vala parser/manyrule.vala parser/oneofrule.vala parser/optionalrule.vala parser/parser.vala parser/parsercallback.vala parser/rule.vala parser/scanner.vala parser/sequencerule.vala parser/stubrule.vala parser/token.vala parser/tokentype.vala taglets/tagletdeprecated.vala taglets/tagletinheritdoc.vala taglets/tagletinit.vala taglets/tagletlink.vala taglets/tagletparam.vala taglets/tagletreturn.vala taglets/tagletsee.vala taglets/tagletsince.vala taglets/tagletthrows.vala highlighter/scanner.vala highlighter/codescanner.vala highlighter/xmlscanner.vala highlighter/codetoken.vala highlighter/highlighter.vala html/basicdoclet.vala html/linkhelper.vala html/cssclassresolver.vala html/htmlmarkupwriter.vala html/htmlrenderer.vala
/build/vala-0.48.1/compiler/valac: line 117: /build/vala-0.48.1/compiler/.libs/lt-valac: cannot execute binary file: Exec format error
/build/vala-0.48.1/compiler/valac: line 117: /build/vala-0.48.1/compiler/.libs/lt-valac: Success
make[2]: *** [Makefile:1835: libvaladoc.vala.stamp] Error 126
make[2]: Leaving directory '/build/vala-0.48.1/libvaladoc'
make[1]: *** [Makefile:545: all-recursive] Error 1
make[1]: Leaving directory '/build/vala-0.48.1'
make: *** [Makefile:433: all] Error 2
builder for '/nix/store/yl46gc7sxz75442sra6fzjg86cnqyqjp-vala-0.48.1-aarch64-unknown-linux-gnu.drv' failed with exit code 2
```

And `nix-build -A pkgsCross.aarch64-multiplatform.dconf` fails during the configuration phase with:
```
Found Pkg-config: NO
WARNING: Could not detect glib version, assuming 2.54. You may get build errors if your glib is older.
Program abicheck.sh found: YES (/build/dconf-0.36.0/gsettings/abicheck.sh)
Found CMake: NO
Run-time dependency vapigen found: NO (tried pkgconfig)

client/meson.build:60:2: ERROR: Dependency "vapigen" not found, tried pkgconfig
```

**Notify maintainers**

Note: Just as a FYI:
- `vala`: @antono @jtojnar @lethalman @peterhoeg @worldofpeace 
- `dconf`: @hedning @jtojnar @worldofpeace

---
GitHub: https://github.com/NixOS/nixpkgs/issues/93248
