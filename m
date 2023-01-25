From: "pennae" <github@quasiparticle.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/25] nixos/make-options-doc: enable smartquotes and replacements
Date: Wed, 25 Jan 2023 23:45:42 +0000
Message-ID: <212684.patch.9ff987764cc4@nixpkgs.nixlore.dev>
In-Reply-To: <212684@nixpkgs.nixlore.dev>
References: <212684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212684/commits/9ff987764cc40a55968b630d245bb8a6991378a7
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the rest of the nixos manual has them enabled, so we should enable them
here too for consistency.

this changes rendered output pervasively. changes also include quotes in
types (eg in `strings concatenated with "\n"`), but since those are not
code this is probably fine. if not we can probably add a myst role to
inhibit replacements.
---
 nixos/lib/make-options-doc/optionsToDocbook.py | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/lib/make-options-doc/optionsToDocbook.py b/nixos/lib/make-options-doc/optionsToDocbook.py
index f9b7dd7f2c49..adb009745e33 100644
--- a/nixos/lib/make-options-doc/optionsToDocbook.py
+++ b/nixos/lib/make-options-doc/optionsToDocbook.py
@@ -199,6 +199,7 @@ class Converter:
             {
                 'maxNesting': 100,   # default is 20
                 'html': False,       # not useful since we target many formats
+                'typographer': True, # required for smartquotes
             },
             renderer_cls=Renderer
         )
@@ -208,6 +209,7 @@ class Converter:
         self._md.use(container_plugin, name="{.warning}")
         self._md.use(deflist_plugin)
         self._md.use(myst_role_plugin)
+        self._md.enable(["smartquotes", "replacements"])
 
         self._manpage_urls = frozendict(manpage_urls)
 
