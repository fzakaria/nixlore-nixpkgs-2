From: "pennae" <github@quasiparticle.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/25] nixos/make-options-doc: disable inline html
Date: Wed, 25 Jan 2023 23:45:40 +0000
Message-ID: <212684.patch.6b677d914895@nixpkgs.nixlore.dev>
In-Reply-To: <212684@nixpkgs.nixlore.dev>
References: <212684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212684/commits/6b677d91489589d7147292c1aaf5f5bea3c54f9d
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we target not only html, but also manpages. inline html is not helpful
for the latter.
---
 nixos/lib/make-options-doc/optionsToDocbook.py | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/nixos/lib/make-options-doc/optionsToDocbook.py b/nixos/lib/make-options-doc/optionsToDocbook.py
index d671c046ee1b..4fedf9edbe19 100644
--- a/nixos/lib/make-options-doc/optionsToDocbook.py
+++ b/nixos/lib/make-options-doc/optionsToDocbook.py
@@ -194,7 +194,14 @@ class Renderer(markdown_it.renderer.RendererProtocol):
 
 class Converter:
     def __init__(self, manpage_urls: Dict[str, str]):
-        self._md = markdown_it.MarkdownIt(renderer_cls=Renderer)
+        self._md = markdown_it.MarkdownIt(
+            "commonmark",
+            {
+                'maxNesting': 100,   # default is 20
+                'html': False,       # not useful since we target many formats
+            },
+            renderer_cls=Renderer
+        )
         # TODO maybe fork the plugin and have only a single rule for all?
         self._md.use(container_plugin, name="{.note}")
         self._md.use(container_plugin, name="{.important}")
