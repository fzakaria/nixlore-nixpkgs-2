From: "pennae" <github@quasiparticle.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/20] nixos-render-docs: style file literals in manpages
Date: Fri, 03 Feb 2023 01:49:05 +0000
Message-ID: <214292.patch.ecbcb9a9802f@nixpkgs.nixlore.dev>
In-Reply-To: <214292@nixpkgs.nixlore.dev>
References: <214292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214292/commits/ecbcb9a9802fa9d4b6096ff432c5c28e9e482bab
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

similar to inline code these were indistinguishale from other text.
render then in italic font instead, like mdoc .Pa does.
---
 .../nix/nixos-render-docs/src/nixos_render_docs/manpage.py    | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/manpage.py b/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/manpage.py
index 5a16884a67df..29a2981e51b8 100644
--- a/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/manpage.py
+++ b/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/manpage.py
@@ -285,9 +285,7 @@ class ManpageRenderer(Renderer):
                   env: MutableMapping[str, Any]) -> str:
         if token.meta['name'] in [ 'command', 'env', 'option' ]:
             return f'\\fB{man_escape(token.content)}\\fP'
-        elif token.meta['name'] == 'file':
-            return f'{man_escape(token.content)}'
-        elif token.meta['name'] == 'var':
+        elif token.meta['name'] in [ 'file', 'var' ]:
             return f'\\fI{man_escape(token.content)}\\fP'
         elif token.meta['name'] == 'manpage':
             [page, section] = [ s.strip() for s in token.content.rsplit('(', 1) ]
