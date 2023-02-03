From: "pennae" <github@quasiparticle.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/20] nixos-render-docs: remove the ... escape in manpages
Date: Fri, 03 Feb 2023 01:49:03 +0000
Message-ID: <214292.patch.0529c9ef09ba@nixpkgs.nixlore.dev>
In-Reply-To: <214292@nixpkgs.nixlore.dev>
References: <214292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214292/commits/0529c9ef09ba865195a3ac0cb7a51d83106cbb4d
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is a holdover from docbook stylesheets. not really sure why they
did that.
---
 .../tools/nix/nixos-render-docs/src/nixos_render_docs/manpage.py | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/manpage.py b/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/manpage.py
index 15fb258b4a0a..8adae2c8a0b0 100644
--- a/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/manpage.py
+++ b/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/manpage.py
@@ -37,7 +37,6 @@ _roff_escapes = {
     ord('^'): "\\(ha",
     ord('`'): "\\(ga",
     ord('~'): "\\(ti",
-    ord('…'): "...", # TODO docbook compat, remove later
 }
 def man_escape(s: str) -> str:
     s = s.translate(_roff_escapes)
