From: "pennae" <github@quasiparticle.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/22] nixos-render-docs: rename manual docbook converter to docbook-section
Date: Wed, 08 Feb 2023 15:18:20 +0000
Message-ID: <215324.patch.67917ac10250@nixpkgs.nixlore.dev>
In-Reply-To: <215324@nixpkgs.nixlore.dev>
References: <215324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215324/commits/67917ac102507cde972131a03779d78980fb96c4
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we'll soon add another docbook converter that does not emit a section as
a collection of chapters, but sections or chapters on their own. this
should clarify naming a bit before there can be any confusion.
---
 nixos/doc/manual/default.nix                       |  2 +-
 .../src/nixos_render_docs/manual.py                | 14 +++++++-------
 2 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/nixos/doc/manual/default.nix b/nixos/doc/manual/default.nix
index b5b6bce84450..9f0998089787 100644
--- a/nixos/doc/manual/default.nix
+++ b/nixos/doc/manual/default.nix
@@ -73,7 +73,7 @@ let
   modulesDoc = runCommand "modules.xml" {
     nativeBuildInputs = [ pkgs.nixos-render-docs ];
   } ''
-    nixos-render-docs manual docbook \
+    nixos-render-docs manual docbook-section \
       --manpage-urls ${manpageUrls} \
       "$out" \
       --section \
diff --git a/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/manual.py b/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/manual.py
index 8c2d41457539..8bb108d8c251 100644
--- a/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/manual.py
+++ b/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/manual.py
@@ -79,7 +79,7 @@ class ManualDocBookRenderer(DocBookRenderer):
         info = f" language={quoteattr(token.info)}" if token.info != "" else ""
         return f"<programlisting{info}>\n{escape(token.content)}</programlisting>"
 
-class DocBookConverter(BaseConverter):
+class DocBookSectionConverter(BaseConverter):
     __renderer__ = ManualDocBookRenderer
 
     def finalize(self) -> str:
@@ -124,16 +124,16 @@ class ChaptersAction(argparse.Action):
         if sections is None: raise argparse.ArgumentError(self, "no active section")
         sections[-1].chapters.extend(map(Path, cast(Sequence[str], values)))
 
-def _build_cli_db(p: argparse.ArgumentParser) -> None:
+def _build_cli_db_section(p: argparse.ArgumentParser) -> None:
     p.add_argument('--manpage-urls', required=True)
     p.add_argument("outfile")
     p.add_argument("--section", dest="contents", action=SectionAction, nargs=0)
     p.add_argument("--section-id", dest="contents", action=SectionIDAction)
     p.add_argument("--chapters", dest="contents", action=ChaptersAction, nargs='+')
 
-def _run_cli_db(args: argparse.Namespace) -> None:
+def _run_cli_db_section(args: argparse.Namespace) -> None:
     with open(args.manpage_urls, 'r') as manpage_urls:
-        md = DocBookConverter(json.load(manpage_urls))
+        md = DocBookSectionConverter(json.load(manpage_urls))
         for section in args.contents:
             md.add_section(section.id, section.chapters)
         with open(args.outfile, 'w') as f:
@@ -141,10 +141,10 @@ def _run_cli_db(args: argparse.Namespace) -> None:
 
 def build_cli(p: argparse.ArgumentParser) -> None:
     formats = p.add_subparsers(dest='format', required=True)
-    _build_cli_db(formats.add_parser('docbook'))
+    _build_cli_db_section(formats.add_parser('docbook-section'))
 
 def run_cli(args: argparse.Namespace) -> None:
-    if args.format == 'docbook':
-        _run_cli_db(args)
+    if args.format == 'docbook-section':
+        _run_cli_db_section(args)
     else:
         raise RuntimeError('format not hooked up', args)
