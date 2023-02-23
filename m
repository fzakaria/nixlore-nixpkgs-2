From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] nixos-render-docs: add manual html renderer, use it for the nixos manual
Date: Thu, 23 Feb 2023 15:53:20 +0000
Message-ID: <217342.c1442020388@nixpkgs.nixlore.dev>
In-Reply-To: <217342@nixpkgs.nixlore.dev>
References: <217342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217342#issuecomment-1442020388
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yay! Thanks so much for putting in this huge effort.

It's a lot to review, so I started with trying to build on `x86_64-darwin`.

Build failed
```shell-session
cd ./doc
nix-build .
```
```log
this derivation will be built:
  /nix/store/jsjk7gqsk463sa4bxp7hjmr3p6sc9nbl-nixpkgs-manual.drv
building '/nix/store/jsjk7gqsk463sa4bxp7hjmr3p6sc9nbl-nixpkgs-manual.drv'...
unpacking sources
unpacking source archive /nix/store/2lqirqf8kcnizf6lrss9fc6n0dsslqdj-doc
source root is doc
patching sources
ln: failed to create symbolic link './doc-support/result/3n4brrn616lgmsbrw5mc3ifmv6iy6n2m-doc-support': Permission denied
/nix/store/32knm2y5g4x541xav6r6y7rhij8cg7lx-stdenv-darwin/setup: line 138: pop_var_context: head of shell_variables not a function context
error: builder for '/nix/store/jsjk7gqsk463sa4bxp7hjmr3p6sc9nbl-nixpkgs-manual.drv' failed with exit code 1;
       last 6 log lines:
       > unpacking sources
       > unpacking source archive /nix/store/2lqirqf8kcnizf6lrss9fc6n0dsslqdj-doc
       > source root is doc
       > patching sources
       > ln: failed to create symbolic link './doc-support/result/3n4brrn616lgmsbrw5mc3ifmv6iy6n2m-doc-support': Permission denied
       > /nix/store/32knm2y5g4x541xav6r6y7rhij8cg7lx-stdenv-darwin/setup: line 138: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/jsjk7gqsk463sa4bxp7hjmr3p6sc9nbl-nixpkgs-manual.drv'.
```
A local build with `make` also failed:

Make output
```shell-session
cd ./doc
nix-shell
make
```
```log
(cd doc-support; nix-build)
trace: lib.zip is deprecated, use lib.zipAttrsWith instead
trace: warning: lib.readPathsFromFile is deprecated, use a list instead
trace: warning: replaceChars is a deprecated alias of replaceStrings, replace usages of it with replaceStrings.
trace: `lib.nixpkgsVersion` is deprecated, use `lib.version` instead!
trace: lib.crossLists is deprecated, use lib.cartesianProductOfSets instead
trace: Warning: `showVal` is deprecated and will be removed in the next release, please use `traceSeqN`
trace: warning: literalExample is deprecated, use literalExpression instead, or use literalDocBook for a non-Nix description.
/nix/store/3n4brrn616lgmsbrw5mc3ifmv6iy6n2m-doc-support
make: Circular manual-full.xml <- manual-full.xml dependency dropped.
xmllint --nonet --xinclude --noxincludenode manual.xml --output manual-full.xml
warning: failed to load external entity "functions/library/generated/index.xml"
functions/library.xml:13: element include: XInclude error : could not load functions/library/generated/index.xml, and no fallback was found
jing doc-support/result/docbook.rng manual-full.xml
/Users/tweag/src/nixpkgs/doc/manual-full.xml:1429:81: error: element "xi:include" not allowed here; expected the element end-tag or element "address", "anchor", "annotation", "bibliography", "bibliolist", "blockquote", "bridgehead", "calloutlist", "caution", "classsynopsis", "cmdsynopsis", "constraintdef", "constructorsynopsis", "destructorsynopsis", "epigraph", "equation", "example", "fieldsynopsis", "figure", "formalpara", "funcsynopsis", "glossary", "glosslist", "important", "index", "indexterm", "informalequation", "informalexample", "informalfigure", "informaltable", "itemizedlist", "literallayout", "mediaobject", "methodsynopsis", "msgset", "note", "orderedlist", "para", "procedure", "productionset", "programlisting", "programlistingco", "qandaset", "refentry", "remark", "revhistory", "screen", "screenco", "screenshot", "section", "segmentedlist", "sidebar", "simpara", "simplelist", "simplesect", "synopsis", "table", "task", "tip", "toc", "variablelist" or "warning"
make: *** [Makefile:45: validate] Error 1
```
