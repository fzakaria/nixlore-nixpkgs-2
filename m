From: "pennae" <github@quasiparticle.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/20] nixos-render-docs: support compact lists in manpages
Date: Fri, 03 Feb 2023 01:49:01 +0000
Message-ID: <214292.patch.62bf59f9ec0f@nixpkgs.nixlore.dev>
In-Reply-To: <214292@nixpkgs.nixlore.dev>
References: <214292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214292/commits/62bf59f9ec0fb7f032541519dee7fa5a35104f0d
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

most of the lists in option docs are actually compact, but docbook to
manpage processing always rendered them as non-compact. compactifying
these lists improves readability somewhat since most lists and their
contents are pretty short.
---
 .../nix/nixos-render-docs/src/nixos_render_docs/manpage.py    | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/manpage.py b/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/manpage.py
index 8188cfb9871b..b64e06a97df3 100644
--- a/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/manpage.py
+++ b/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/manpage.py
@@ -165,7 +165,7 @@ class ManpageRenderer(Renderer):
                        env: MutableMapping[str, Any]) -> str:
         self._enter_block()
         lst = self._list_stack[-1]
-        maybe_space = '' if not lst.first_item_seen else '.sp\n'
+        maybe_space = '' if lst.compact or not lst.first_item_seen else '.sp\n'
         lst.first_item_seen = True
         head = "•"
         if lst.next_idx is not None:
@@ -182,7 +182,7 @@ class ManpageRenderer(Renderer):
         return ".RE"
     def bullet_list_open(self, token: Token, tokens: Sequence[Token], i: int, options: OptionsDict,
                          env: MutableMapping[str, Any]) -> str:
-        self._list_stack.append(List(width=4, compact=False))
+        self._list_stack.append(List(width=4, compact=bool(token.meta['compact'])))
         return self._maybe_parbreak()
     def bullet_list_close(self, token: Token, tokens: Sequence[Token], i: int, options: OptionsDict,
                           env: MutableMapping[str, Any]) -> str:
