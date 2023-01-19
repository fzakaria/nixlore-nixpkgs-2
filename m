From: "pennae" <github@quasiparticle.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/12] nixos/make-options-doc: don't escape link urls twice
Date: Thu, 19 Jan 2023 15:35:34 +0000
Message-ID: <211598.patch.13f7f762560e@nixpkgs.nixlore.dev>
In-Reply-To: <211598@nixpkgs.nixlore.dev>
References: <211598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211598/commits/13f7f762560eae0ae8ddfe63580c0828ed8507e5
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mistune already does escaping. it does escaping for html, but the
difference is small enough that can just ignore that we're actually
targeting docbook here.
---
 nixos/lib/make-options-doc/mergeJSON.py | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/nixos/lib/make-options-doc/mergeJSON.py b/nixos/lib/make-options-doc/mergeJSON.py
index c9dcfe20b095..0cc357415bf2 100644
--- a/nixos/lib/make-options-doc/mergeJSON.py
+++ b/nixos/lib/make-options-doc/mergeJSON.py
@@ -80,15 +80,14 @@ class Renderer(mistune.renderers.BaseRenderer):
             if text == "":
                 tag = "xref"
             attr = "linkend"
-            link = quoteattr(link[1:])
+            link = link[1:]
         else:
             # try to faithfully reproduce links that were of the form <link href="..."/>
             # in docbook format
             if text == link:
                 text = ""
             attr = "xlink:href"
-            link = quoteattr(link)
-        return f"<{tag} {attr}={link}>{text}</{tag}>"
+        return f"<{tag} {attr}=\"{link}\">{text}</{tag}>"
     def list(self, text, ordered, level, start=None):
         if ordered:
             raise NotImplementedError("ordered lists not supported yet")
