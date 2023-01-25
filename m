From: "pennae" <github@quasiparticle.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/25] nixos-render-docs: move escaping functions to new modules
Date: Wed, 25 Jan 2023 23:45:44 +0000
Message-ID: <212684.patch.986e48ca2285@nixpkgs.nixlore.dev>
In-Reply-To: <212684@nixpkgs.nixlore.dev>
References: <212684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212684/commits/986e48ca22857d4cb5f86df663e7fb2834cb63bd
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

these modules will be extended with more functionality. md will
ultimately contain MD-related code such as parsers and converter base
classes. docbook will contain renderers.
---
 .../src/nixos_render_docs/__init__.py         | 29 +++----------------
 .../src/nixos_render_docs/docbook.py          | 12 ++++++++
 .../src/nixos_render_docs/md.py               | 12 ++++++++
 3 files changed, 28 insertions(+), 25 deletions(-)
 create mode 100644 pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/docbook.py
 create mode 100644 pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/md.py

diff --git a/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/__init__.py b/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/__init__.py
index 350f324b33cf..85239e13fe92 100644
--- a/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/__init__.py
+++ b/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/__init__.py
@@ -16,6 +16,9 @@ from mdit_py_plugins.deflist import deflist_plugin
 from mdit_py_plugins.myst_role import myst_role_plugin
 from xml.sax.saxutils import escape, quoteattr
 
+from .docbook import make_xml_id
+from .md import md_escape
+
 class Renderer(markdown_it.renderer.RendererProtocol):
     __output__ = "docbook"
     def __init__(self, parser=None):
@@ -276,30 +279,6 @@ def convertMD(options: Dict[str, Any]) -> str:
 
     return options
 
-id_translate_table = {
-    ord('*'): ord('_'),
-    ord('<'): ord('_'),
-    ord(' '): ord('_'),
-    ord('>'): ord('_'),
-    ord('['): ord('_'),
-    ord(']'): ord('_'),
-    ord(':'): ord('_'),
-    ord('"'): ord('_'),
-}
-
-md_escape_table = {
-    ord('*'): '\\*',
-    ord('<'): '\\<',
-    ord('['): '\\[',
-    ord('`'): '\\`',
-    ord('.'): '\\.',
-    ord('#'): '\\#',
-    ord('&'): '\\&',
-    ord('\\'): '\\\\',
-}
-def md_escape(s: str) -> str:
-    return s.translate(md_escape_table)
-
 def need_env(n):
     if n not in os.environ:
         raise RuntimeError("required environment variable not set", n)
@@ -369,7 +348,7 @@ def main():
 
     for name in keys:
         opt = options[name]
-        id = OTD_OPTION_ID_PREFIX + name.translate(id_translate_table)
+        id = OTD_OPTION_ID_PREFIX + make_xml_id(name)
         print(f"""<varlistentry>""")
         # NOTE adding extra spaces here introduces spaces into xref link expansions
         print(f"""<term xlink:href={quoteattr("#" + id)} xml:id={quoteattr(id)}>""", end='')
diff --git a/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/docbook.py b/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/docbook.py
new file mode 100644
index 000000000000..f418e1a7e496
--- /dev/null
+++ b/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/docbook.py
@@ -0,0 +1,12 @@
+_xml_id_translate_table = {
+    ord('*'): ord('_'),
+    ord('<'): ord('_'),
+    ord(' '): ord('_'),
+    ord('>'): ord('_'),
+    ord('['): ord('_'),
+    ord(']'): ord('_'),
+    ord(':'): ord('_'),
+    ord('"'): ord('_'),
+}
+def make_xml_id(s: str) -> str:
+    return s.translate(_xml_id_translate_table)
diff --git a/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/md.py b/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/md.py
new file mode 100644
index 000000000000..691b9af4a8cb
--- /dev/null
+++ b/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/md.py
@@ -0,0 +1,12 @@
+_md_escape_table = {
+    ord('*'): '\\*',
+    ord('<'): '\\<',
+    ord('['): '\\[',
+    ord('`'): '\\`',
+    ord('.'): '\\.',
+    ord('#'): '\\#',
+    ord('&'): '\\&',
+    ord('\\'): '\\\\',
+}
+def md_escape(s: str) -> str:
+    return s.translate(_md_escape_table)
