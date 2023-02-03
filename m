From: "pennae" <github@quasiparticle.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/20] nixos-render-docs: make manpage deflists a little nicer
Date: Fri, 03 Feb 2023 01:49:06 +0000
Message-ID: <214292.patch.76a716bc40b1@nixpkgs.nixlore.dev>
In-Reply-To: <214292@nixpkgs.nixlore.dev>
References: <214292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214292/commits/76a716bc40b1ae29232d7ad8fdac3c232f212ee5
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

indent the entire list by 4, just like each definition is already
indented by 4. this matches rendering in html, which indents terms once
and indents definitions twice.
---
 .../nix/nixos-render-docs/src/nixos_render_docs/manpage.py    | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/manpage.py b/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/manpage.py
index 29a2981e51b8..d1cd8c95a7c7 100644
--- a/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/manpage.py
+++ b/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/manpage.py
@@ -263,10 +263,10 @@ class ManpageRenderer(Renderer):
         return self._admonition_close()
     def dl_open(self, token: Token, tokens: Sequence[Token], i: int, options: OptionsDict,
                 env: MutableMapping[str, Any]) -> str:
-        return ""
+        return ".RS 4"
     def dl_close(self, token: Token, tokens: Sequence[Token], i: int, options: OptionsDict,
                  env: MutableMapping[str, Any]) -> str:
-        return ""
+        return ".RE"
     def dt_open(self, token: Token, tokens: Sequence[Token], i: int, options: OptionsDict,
                 env: MutableMapping[str, Any]) -> str:
         return ".PP"
