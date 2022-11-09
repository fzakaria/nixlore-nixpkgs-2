From: "Chuang Zhu" <git@chuang.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tootle: fix build
Date: Wed, 09 Nov 2022 10:28:25 +0000
Message-ID: <200364.patch.7e12550ff9d5@nixpkgs.nixlore.dev>
In-Reply-To: <200364@nixpkgs.nixlore.dev>
References: <200364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200364/commits/7e12550ff9d5c9814cb4f46dc736bb2f4627d373
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/tootle/default.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/misc/tootle/default.nix b/pkgs/applications/misc/tootle/default.nix
index 422cf8ea7623..a552b5721b32 100644
--- a/pkgs/applications/misc/tootle/default.nix
+++ b/pkgs/applications/misc/tootle/default.nix
@@ -3,7 +3,7 @@
 , fetchFromGitHub
 , nix-update-script
 , fetchpatch
-, vala_0_54
+, vala
 , meson
 , ninja
 , pkg-config
@@ -50,6 +50,11 @@ stdenv.mkDerivation rec {
       url = "https://git.alpinelinux.org/aports/plain/community/tootle/0003-make-app-entries-private.patch?id=c973e68e3cba855f1601ef010afa9a14578b9499";
       sha256 = "sha256-zwU0nxf/haBZl4tOYDmMzwug+HC6lLDT8/12Wt62+S4=";
     })
+    # https://github.com/flathub/com.github.bleakgrey.tootle/pull/22
+    (fetchpatch {
+      url = "https://github.com/flathub/com.github.bleakgrey.tootle/raw/6b524dc13143e4827f67628e33dcf161d862af29/Fix-construct-prop.patch";
+      sha256 = "sha256-zOIMy9+rY2aRcPHcGWU/x6kf/xb7VnuHdsKQ0FO1Cyc=";
+    })
   ];
 
   nativeBuildInputs = [
@@ -57,11 +62,7 @@ stdenv.mkDerivation rec {
     ninja
     pkg-config
     python3
-    # Does not build with Vala 0.56.1:
-    # ../src/Widgets/Status.vala:8.43-8.56: error: construct
-    # properties not supported for specified property type
-    # public API.NotificationType? kind { get; construct set; }
-    vala_0_54
+    vala
     wrapGAppsHook
   ];
 
@@ -93,6 +94,5 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/bleakgrey/tootle";
     license = licenses.gpl3;
     maintainers = with maintainers; [ dtzWill ];
-    broken = true;
   };
 }
