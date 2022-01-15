From: "Philipp Woelfel" <woelfel@ucalgary.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Cleanup: Factor out lib for metadata
Date: Sat, 15 Jan 2022 02:09:36 +0000
Message-ID: <155063.patch.610b8b221042@nixpkgs.nixlore.dev>
In-Reply-To: <155063@nixpkgs.nixlore.dev>
References: <155063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155063/commits/610b8b2210428080020d00ec0e083fb54fedaf1f
X-GitHub-Login: PhilippWoelfel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/themes/lightly-qt/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/data/themes/lightly-qt/default.nix b/pkgs/data/themes/lightly-qt/default.nix
index 8058cea788b1..7b653d952424 100644
--- a/pkgs/data/themes/lightly-qt/default.nix
+++ b/pkgs/data/themes/lightly-qt/default.nix
@@ -32,11 +32,11 @@ mkDerivation rec {
     extra-cmake-modules
   ];
 
-  meta = {
+  meta = with lib; {
     description = "A fork of breeze theme style that aims to be visually modern and minimalistic";
     homepage = "https://github.com/Luwx/Lightly";
-    license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ pwoelfel ];
-    platforms = lib.platforms.all;
+    license = licenses.gpl2Plus;
+    maintainers = [ maintainers.pwoelfel ];
+    platforms = platforms.all;
   };
 }
