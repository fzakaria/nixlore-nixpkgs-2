From: "pennae" <github@quasiparticle.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/25] nixos/make-options-doc: render option types through md
Date: Wed, 25 Jan 2023 23:45:41 +0000
Message-ID: <212684.patch.de22a26b4c66@nixpkgs.nixlore.dev>
In-Reply-To: <212684@nixpkgs.nixlore.dev>
References: <212684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212684/commits/de22a26b4c66fc27b0dbb1f48ed2082305c3de23
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

no changes to rendered output, but options.xml loses a few spaces.
---
 .../lib/make-options-doc/optionsToDocbook.py  | 20 +++++++++++++++++--
 1 file changed, 18 insertions(+), 2 deletions(-)

diff --git a/nixos/lib/make-options-doc/optionsToDocbook.py b/nixos/lib/make-options-doc/optionsToDocbook.py
index 4fedf9edbe19..f9b7dd7f2c49 100644
--- a/nixos/lib/make-options-doc/optionsToDocbook.py
+++ b/nixos/lib/make-options-doc/optionsToDocbook.py
@@ -263,6 +263,10 @@ def convertMD(options: Dict[str, Any]) -> str:
             convertCode(name, option, 'example')
             convertCode(name, option, 'default')
 
+            if typ := option.get('type'):
+                ro = " *(read only)*" if option.get('readOnly', False) else ""
+                option['type'] = md.render(f'*Type:* {md_escape(typ)}{ro}')
+
             if 'relatedPackages' in option:
                 option['relatedPackages'] = md.render(option['relatedPackages'])
         except Exception as e:
@@ -281,6 +285,19 @@ id_translate_table = {
     ord('"'): ord('_'),
 }
 
+md_escape_table = {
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
+    return s.translate(md_escape_table)
+
 def need_env(n):
     if n not in os.environ:
         raise RuntimeError("required environment variable not set", n)
@@ -358,8 +375,7 @@ for name in keys:
     print(f"""<listitem>""")
     print(opt['description'])
     if typ := opt.get('type'):
-        ro = " <emphasis>(read only)</emphasis>" if opt.get('readOnly', False) else ""
-        print(f"""<para><emphasis>Type:</emphasis> {escape(typ)}{ro}</para>""")
+        print(typ)
     if default := opt.get('default'):
         print(default)
     if example := opt.get('example'):
