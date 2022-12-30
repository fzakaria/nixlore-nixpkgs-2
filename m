From: "dylhack.dev" <followmelikethunder@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add wrapGAppsHook to build inputs
Date: Fri, 30 Dec 2022 23:30:21 +0000
Message-ID: <208426.patch.689aaa51d415@nixpkgs.nixlore.dev>
In-Reply-To: <208426@nixpkgs.nixlore.dev>
References: <208426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208426/commits/689aaa51d4151ab75b632cdf7633a0e10771a161
X-GitHub-Login: dylhack
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/qflipper/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/qflipper/default.nix b/pkgs/tools/misc/qflipper/default.nix
index 558e40788e05..3cd37747c9b4 100644
--- a/pkgs/tools/misc/qflipper/default.nix
+++ b/pkgs/tools/misc/qflipper/default.nix
@@ -6,6 +6,7 @@
 , libusb1
 , libGL
 , qmake
+, wrapGAppsHook
 , wrapQtAppsHook
 , mkDerivation
 
@@ -44,6 +45,7 @@ mkDerivation {
     pkg-config
     qmake
     qttools
+    wrapGAppsHook
     wrapQtAppsHook
   ];
 
@@ -69,6 +71,8 @@ mkDerivation {
     "CONFIG+=qtquickcompiler"
   ];
 
+  dontWrapGApps = true;
+
   postPatch = ''
     substituteInPlace qflipper_common.pri \
         --replace 'GIT_VERSION = unknown' 'GIT_VERSION = "${version}"' \
@@ -98,5 +102,4 @@ mkDerivation {
     maintainers = with maintainers; [ cab404 ];
     platforms = [ "x86_64-linux" "x86_64-darwin" "aarch64-linux" ]; # qtbase doesn't build yet on aarch64-darwin
   };
-
 }
