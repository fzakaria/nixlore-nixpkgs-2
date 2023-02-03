From: "pennae" <github@quasiparticle.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/20] nixos-render-docs: indent and embolden list item heads in manpages
Date: Fri, 03 Feb 2023 01:49:07 +0000
Message-ID: <214292.patch.a8abbbe34c85@nixpkgs.nixlore.dev>
In-Reply-To: <214292@nixpkgs.nixlore.dev>
References: <214292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214292/commits/a8abbbe34c85e9390f21326ea2067794ed1e92fd
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this matches what html outputs do more closely, and feels like it'll be
easier to read because it looks less like just another paragraph.
---
 .../nix/nixos-render-docs/src/nixos_render_docs/manpage.py    | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/manpage.py b/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/manpage.py
index d1cd8c95a7c7..c6836ade33be 100644
--- a/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/manpage.py
+++ b/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/manpage.py
@@ -172,12 +172,12 @@ class ManpageRenderer(Renderer):
         lst.first_item_seen = True
         head = "•"
         if lst.next_idx is not None:
-            head = f" {lst.next_idx}."
+            head = f"{lst.next_idx}."
             lst.next_idx += 1
         return (
             f'{maybe_space}'
             f'.RS {lst.width}\n'
-            f"\\h'-{lst.width}'{man_escape(head)}\\h'{lst.width - len(head)}'\\c"
+            f"\\h'-{len(head) + 1}'\\fB{man_escape(head)}\\fP\\h'1'\\c"
         )
     def list_item_close(self, token: Token, tokens: Sequence[Token], i: int, options: OptionsDict,
                         env: MutableMapping[str, Any]) -> str:
