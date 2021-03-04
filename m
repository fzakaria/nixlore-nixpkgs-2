From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nheko: 0.8.1 -> 0.8.2
Date: Thu, 04 Mar 2021 08:23:38 +0000
Message-ID: <115052.patch.5b61276833e1@nixpkgs.nixlore.dev>
In-Reply-To: <115052@nixpkgs.nixlore.dev>
References: <115052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115052/commits/5b61276833e1b6940ca70ca8ee111f94420a149d
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/nheko/default.nix   | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/nheko/default.nix b/pkgs/applications/networking/instant-messengers/nheko/default.nix
index 927f89c94939..722155e19a57 100644
--- a/pkgs/applications/networking/instant-messengers/nheko/default.nix
+++ b/pkgs/applications/networking/instant-messengers/nheko/default.nix
@@ -7,7 +7,6 @@
 , lmdb
 , lmdbxx
 , libsecret
-, tweeny
 , mkDerivation
 , qtbase
 , qtkeychain
@@ -26,17 +25,19 @@
 , voipSupport ? true
 , gst_all_1
 , libnice
+, screensharingSupport ? true
+, xorg
 }:
 
 mkDerivation rec {
   pname = "nheko";
-  version = "0.8.1";
+  version = "0.8.2";
 
   src = fetchFromGitHub {
     owner = "Nheko-Reborn";
     repo = "nheko";
     rev = "v${version}";
-    sha256 = "1v7k3ifzi05fdr06hmws1wkfl1bmhrnam3dbwahp086vkj0r8524";
+    sha256 = "0362hkbprc6jqlgmvzwxyvify4b1ldjakyqdz55m25xsypbpv2f3";
   };
 
   nativeBuildInputs = [
@@ -47,7 +48,6 @@ mkDerivation rec {
 
   buildInputs = [
     nlohmann_json
-    tweeny
     mtxclient
     olm
     boost17x
@@ -69,7 +69,8 @@ mkDerivation rec {
       (gst-plugins-good.override { qt5Support = true; })
       gst-plugins-bad
       libnice
-    ]);
+    ])
+    ++ lib.optional screensharingSupport xorg.libxcb;
 
   cmakeFlags = [
     "-DCOMPILE_QML=ON" # see https://github.com/Nheko-Reborn/nheko/issues/389
