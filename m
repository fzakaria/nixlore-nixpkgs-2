From: "SCOTT-HAMILTON" <sgn.hamilton+github@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/applications/window-managers/qtile/default.nix
Date: Sun, 16 May 2021 16:22:11 +0000
Message-ID: <123257.patch.1b936f2aacae@nixpkgs.nixlore.dev>
In-Reply-To: <123257@nixpkgs.nixlore.dev>
References: <123257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123257/commits/1b936f2aacae42f6ffe2ab7b7bcd98ddde9749c1
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/applications/window-managers/qtile/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/window-managers/qtile/default.nix b/pkgs/applications/window-managers/qtile/default.nix
index d1c6e8ca523f..e1378db6c12f 100644
--- a/pkgs/applications/window-managers/qtile/default.nix
+++ b/pkgs/applications/window-managers/qtile/default.nix
@@ -55,8 +55,9 @@ buildPythonApplication rec {
 
   postPatch = ''
     substituteInPlace libqtile/core/manager.py --subst-var-by out $out
-    substituteInPlace libqtile/pangocffi.py --subst-var-by glib ${glib.out}
-    substituteInPlace libqtile/pangocffi.py --subst-var-by pango ${pango.out}
+    substituteInPlace libqtile/pangocffi.py \
+      --subst-var-by glib ${glib.out} \
+      --subst-var-by pango ${pango.out}
     substituteInPlace libqtile/backend/x11/xcursors.py --subst-var-by xcb-cursor ${xcbutilcursor}
     patchShebangs ./scripts/xephyr
   '';
