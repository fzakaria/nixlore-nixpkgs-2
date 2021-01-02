From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vala doesn't cross-compile
Date: Sat, 02 Jan 2021 21:58:50 +0000
Message-ID: <93248.c753534897@nixpkgs.nixlore.dev>
In-Reply-To: <93248@nixpkgs.nixlore.dev>
References: <93248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93248#issuecomment-753534897
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

dconf cross-compilation was fixed by disabling vala support in https://github.com/NixOS/nixpkgs/pull/107808 (in staging-next currently).

`pkgs.pkgsCross.aarch64-multiplatform.vala` still is broken - The build process seems to try to call the `valac` it builds during the build:

```
VALAC doclet.vala errorreporter.vala filehelper.vala moduleloader.vala settings.vala markupwriter.vala gtkdocmarkupwriter.vala devhelp-markupwriter.vala ctyperesolver.vala gtkdocrenderer.vala documentation/commentscanner.vala documentation/documentation.vala documentation/documentationparser.vala documentation/wiki.vala documentation/wikiscanner.vala documentation/gtkdoccommentparser.vala documentation/gtkdoccommentscanner.vala documentation/gtkdocmarkdownparser.vala documentation/gtkdocmarkdownscanner.vala documentation/importerhelper.vala documentation/girmetadata.vala importer/documentationimporter.vala importer/valadocdocumentationimporter.vala importer/valadocdocumentationimporterscanner.vala importer/girdocumentationimporter.vala importer/internalidregistrar.vala api/sourcecomment.vala api/girsourcecomment.vala api/attribute.vala api/array.vala api/callable.vala api/childsymbolregistrar.vala api/class.vala api/constant.vala api/delegate.vala api/enum.vala api/enumvalue.vala api/errorcode.vala api/errordomain.vala api/field.vala api/interface.vala api/item.vala api/method.vala api/namespace.vala api/node.vala api/nodetype.vala api/ownership.vala api/package.vala api/parameter.vala api/pointer.vala api/property.vala api/propertyaccessor.vala api/signal.vala api/signaturebuilder.vala api/sourcefile.vala api/struct.vala api/symbol.vala api/tree.vala api/typeparameter.vala api/typereference.vala api/typesymbol.vala api/visitor.vala content/block.vala content/blockcontent.vala content/comment.vala content/contentfactory.vala content/contentelement.vala content/contentrenderer.vala content/contentvisitor.vala content/embedded.vala content/headline.vala content/inline.vala content/inlinetaglet.vala content/inlinecontent.vala content/wikilink.vala content/link.vala content/list.vala content/listitem.vala content/page.vala content/paragraph.vala content/warning.vala content/note.vala content/resourcelocator.vala content/run.vala content/sourcecode.vala content/styleattributes.vala content/symbollink.vala content/table.vala content/tablecell.vala content/tablerow.vala content/taglet.vala content/text.vala parser/manyrule.vala parser/oneofrule.vala parser/optionalrule.vala parser/parser.vala parser/parsercallback.vala parser/rule.vala parser/scanner.vala parser/sequencerule.vala parser/stubrule.vala parser/token.vala parser/tokentype.vala taglets/tagletdeprecated.vala taglets/tagletinheritdoc.vala taglets/tagletinit.vala taglets/tagletlink.vala taglets/tagletparam.vala taglets/tagletreturn.vala taglets/tagletsee.vala taglets/tagletsince.vala taglets/tagletthrows.vala highlighter/scanner.vala highlighter/codescanner.vala highlighter/xmlscanner.vala highlighter/codetoken.vala highlighter/highlighter.vala html/basicdoclet.vala html/linkhelper.vala html/cssclassresolver.vala html/htmlmarkupwriter.vala html/htmlrenderer.vala
/build/vala-0.48.9/compiler/valac: line 117: /build/vala-0.48.9/compiler/.libs/lt-valac: cannot execute binary file: Exec format error
/build/vala-0.48.9/compiler/valac: line 117: /build/vala-0.48.9/compiler/.libs/lt-valac: Success
make[2]: *** [Makefile:1837: libvaladoc.vala.stamp] Error 126
make[2]: Leaving directory '/build/vala-0.48.9/libvaladoc'
make[1]: *** [Makefile:548: all-recursive] Error 1
make[1]: Leaving directory '/build/vala-0.48.9'
make: *** [Makefile:436: all] Error 2
builder for '/nix/store/8lg280gxihw1pw00m1hwrjxyx5k1c10f-vala-0.48.9-aarch64-unknown-linux-gnu.drv' failed with exit code 2
error: build of '/nix/store/8lg280gxihw1pw00m1hwrjxyx5k1c10f-vala-0.48.9-aarch64-unknown-linux-gnu.drv' failed
```

So we can't get a cross-compiled vala currently.
