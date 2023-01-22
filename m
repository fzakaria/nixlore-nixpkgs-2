From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "[Backport release-22.11] nheko: 0.10.2 -> 0.11.0"
Date: Sun, 22 Jan 2023 00:14:46 +0000
Message-ID: <212014.patch.443603dfeba5@nixpkgs.nixlore.dev>
In-Reply-To: <212014@nixpkgs.nixlore.dev>
References: <212014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212014/commits/443603dfeba5d0e4d05269e8ad3ac8ea72542161
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/nheko/default.nix      | 78 +++++++++----------
 pkgs/development/libraries/coeurl/default.nix |  5 +-
 .../libraries/mtxclient/default.nix           | 30 ++++---
 3 files changed, 53 insertions(+), 60 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/nheko/default.nix b/pkgs/applications/networking/instant-messengers/nheko/default.nix
index 901d476dc62c..50d68eeeba1c 100644
--- a/pkgs/applications/networking/instant-messengers/nheko/default.nix
+++ b/pkgs/applications/networking/instant-messengers/nheko/default.nix
@@ -1,31 +1,30 @@
 { lib
 , stdenv
-, mkDerivation
 , fetchFromGitHub
 , cmake
 , asciidoc
-, pkg-config
-, boost17x
 , cmark
-, coeurl
-, curl
-, libevent
-, libsecret
 , lmdb
 , lmdbxx
-, mtxclient
-, nlohmann_json
-, olm
+, libsecret
+, mkDerivation
 , qtbase
-, qtgraphicaleffects
-, qtimageformats
 , qtkeychain
 , qtmacextras
 , qtmultimedia
-, qtquickcontrols2
+, qtimageformats
 , qttools
-, re2
+, qtquickcontrols2
+, qtgraphicaleffects
+, mtxclient
+, boost17x
 , spdlog
+, olm
+, pkg-config
+, nlohmann_json
+, coeurl
+, libevent
+, curl
 , voipSupport ? true
 , gst_all_1
 , libnice
@@ -33,50 +32,49 @@
 
 mkDerivation rec {
   pname = "nheko";
-  version = "0.11.0";
+  version = "0.10.2";
 
   src = fetchFromGitHub {
     owner = "Nheko-Reborn";
     repo = "nheko";
     rev = "v${version}";
-    hash = "sha256-4Xe3eRnDkgyYB+hUP8TBWTt+m29HVtgcqVEQUUsIpCY=";
+    sha256 = "sha256-gid8XOZ1/hMDGNbse4GYfcAdqHiySWyy4isBgcpekIQ=";
   };
 
   nativeBuildInputs = [
-    asciidoc
-    cmake
     lmdbxx
+    cmake
     pkg-config
+    asciidoc
   ];
 
   buildInputs = [
+    nlohmann_json
+    mtxclient
+    olm
     boost17x
-    cmark
-    coeurl
-    curl
-    libevent
     libsecret
     lmdb
-    mtxclient
-    nlohmann_json
-    olm
+    spdlog
+    cmark
     qtbase
-    qtgraphicaleffects
-    qtimageformats
-    qtkeychain
     qtmultimedia
-    qtquickcontrols2
+    qtimageformats
     qttools
-    re2
-    spdlog
+    qtquickcontrols2
+    qtgraphicaleffects
+    qtkeychain
+    coeurl
+    libevent
+    curl
   ] ++ lib.optional stdenv.isDarwin qtmacextras
-  ++ lib.optionals voipSupport (with gst_all_1; [
-    gstreamer
-    gst-plugins-base
-    (gst-plugins-good.override { qt5Support = true; })
-    gst-plugins-bad
-    libnice
-  ]);
+    ++ lib.optionals voipSupport (with gst_all_1; [
+      gstreamer
+      gst-plugins-base
+      (gst-plugins-good.override { qt5Support = true; })
+      gst-plugins-bad
+      libnice
+    ]);
 
   cmakeFlags = [
     "-DCOMPILE_QML=ON" # see https://github.com/Nheko-Reborn/nheko/issues/389
@@ -90,11 +88,11 @@ mkDerivation rec {
   meta = with lib; {
     description = "Desktop client for the Matrix protocol";
     homepage = "https://github.com/Nheko-Reborn/nheko";
-    license = licenses.gpl3Plus;
     maintainers = with maintainers; [ ekleog fpletz ];
     platforms = platforms.all;
     # Should be fixable if a higher clang version is used, see:
     # https://github.com/NixOS/nixpkgs/pull/85922#issuecomment-619287177
-    broken = stdenv.hostPlatform.isDarwin;
+    broken = stdenv.targetPlatform.isDarwin;
+    license = licenses.gpl3Plus;
   };
 }
diff --git a/pkgs/development/libraries/coeurl/default.nix b/pkgs/development/libraries/coeurl/default.nix
index 4d04abee3adc..40712e8beddd 100644
--- a/pkgs/development/libraries/coeurl/default.nix
+++ b/pkgs/development/libraries/coeurl/default.nix
@@ -11,18 +11,17 @@
 
 stdenv.mkDerivation rec {
   pname = "coeurl";
-  version = "0.3.0";
+  version = "0.2.1";
 
   src = fetchFromGitLab {
     domain = "nheko.im";
     owner = "nheko-reborn";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-sN+YSddUOdnJLcnHyWdjNm1PpxCwnkwiqSvyrwUrg6w=";
+    sha256 = "sha256-+FIxi019+jnjpo4NhBQ4tb3ObLrEStMN5YD+MrTLa2E=";
   };
 
   nativeBuildInputs = [ ninja pkg-config meson ];
-
   buildInputs = [ libevent curl spdlog ];
 
   meta = with lib; {
diff --git a/pkgs/development/libraries/mtxclient/default.nix b/pkgs/development/libraries/mtxclient/default.nix
index 7513614a51e8..7f4585c640e1 100644
--- a/pkgs/development/libraries/mtxclient/default.nix
+++ b/pkgs/development/libraries/mtxclient/default.nix
@@ -1,28 +1,26 @@
-{ lib
-, stdenv
+{ lib, stdenv
 , fetchFromGitHub
 , fetchpatch
 , cmake
 , pkg-config
-, coeurl
-, curl
-, libevent
-, nlohmann_json
-, olm
 , openssl
-, re2
+, olm
 , spdlog
+, nlohmann_json
+, coeurl
+, libevent
+, curl
 }:
 
 stdenv.mkDerivation rec {
   pname = "mtxclient";
-  version = "0.9.0";
+  version = "0.8.2";
 
   src = fetchFromGitHub {
     owner = "Nheko-Reborn";
     repo = "mtxclient";
     rev = "v${version}";
-    hash = "sha256-39tdTY2emN3/FxZxwl6dcQn1bOgybws166wqFPJl68M=";
+    sha256 = "sha256-x2c+wZWAWYoKxSqEezoInw3SwcGo9dQNDvuq7racLBA=";
   };
 
   postPatch = ''
@@ -41,16 +39,14 @@ stdenv.mkDerivation rec {
     cmake
     pkg-config
   ];
-
   buildInputs = [
-    coeurl
-    curl
-    libevent
+    spdlog
     nlohmann_json
-    olm
     openssl
-    re2
-    spdlog
+    olm
+    coeurl
+    libevent
+    curl
   ];
 
   meta = with lib; {
