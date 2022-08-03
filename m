From: "pennae" <github@quasiparticle.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] nixos/make-option-docs: add xref support to markdown conversion
Date: Wed, 03 Aug 2022 21:04:36 +0000
Message-ID: <185056.patch.645cfa59ac56@nixpkgs.nixlore.dev>
In-Reply-To: <185056@nixpkgs.nixlore.dev>
References: <185056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185056/commits/645cfa59ac5690187eac40ef2ac67381668acecc
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/make-options-doc/mergeJSON.py | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/lib/make-options-doc/mergeJSON.py b/nixos/lib/make-options-doc/mergeJSON.py
index 8fb0b65c82d8..d7dc6ca30074 100644
--- a/nixos/lib/make-options-doc/mergeJSON.py
+++ b/nixos/lib/make-options-doc/mergeJSON.py
@@ -72,7 +72,10 @@ class Renderer(mistune.renderers.BaseRenderer):
         info = f" language={quoteattr(info)}" if info is not None else ""
         return f"<programlisting{info}>\n{escape(text)}</programlisting>"
     def link(self, link, text=None, title=None):
+        tag = "link"
         if link[0:1] == '#':
+            if text == "":
+                tag = "xref"
             attr = "linkend"
             link = quoteattr(link[1:])
         else:
@@ -82,7 +85,7 @@ class Renderer(mistune.renderers.BaseRenderer):
                 text = ""
             attr = "xlink:href"
             link = quoteattr(link)
-        return f"<link {attr}={link}>{text}</link>"
+        return f"<{tag} {attr}={link}>{text}</{tag}>"
     def list(self, text, ordered, level, start=None):
         if ordered:
             raise NotImplementedError("ordered lists not supported yet")
