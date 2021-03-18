From: "oxalica" <oxalicc@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] libsForQt5.fcitx5-qt: 5.0.2 -> 5.0.3
Date: Thu, 18 Mar 2021 14:14:19 +0000
Message-ID: <116748.patch.2aa8982ca486@nixpkgs.nixlore.dev>
In-Reply-To: <116748@nixpkgs.nixlore.dev>
References: <116748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116748/commits/2aa8982ca48660a16a3487205bf3b57770707b08
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/inputmethods/fcitx5/fcitx5-qt.nix | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/inputmethods/fcitx5/fcitx5-qt.nix b/pkgs/tools/inputmethods/fcitx5/fcitx5-qt.nix
index bfb06a98e8fd..9051867e0ed8 100644
--- a/pkgs/tools/inputmethods/fcitx5/fcitx5-qt.nix
+++ b/pkgs/tools/inputmethods/fcitx5/fcitx5-qt.nix
@@ -1,6 +1,7 @@
 { lib
 , mkDerivation
 , fetchFromGitHub
+, fetchpatch
 , cmake
 , extra-cmake-modules
 , fcitx5
@@ -12,15 +13,28 @@
 
 mkDerivation rec {
   pname = "fcitx5-qt";
-  version = "5.0.2";
+  version = "5.0.3";
 
   src = fetchFromGitHub {
     owner = "fcitx";
     repo = "fcitx5-qt";
     rev = version;
-    sha256 = "sha256-QylvjhjiIujYGKFtL4bKVXpobkN5t6Q2MGf16dsL24A=";
+    sha256 = "sha256-zKGx/lAZeTHkbvADodSuMi69rjNYSdlhp29b/v8XXjA=";
   };
 
+  patches = [
+    # Fix missing includes.
+    (fetchpatch {
+      url = "https://github.com/fcitx/fcitx5-qt/commit/921901a122cbecc5f34fca6b167b63e8ccb8ac39.patch";
+      sha256 = "sha256-RmS9KSTJCgd8q4NuGFBtk4xvLqoFXmcaUDVPWVjrUhs=";
+    })
+    # Fix compatibility with Qt 5.12
+    (fetchpatch {
+      url = "https://github.com/fcitx/fcitx5-qt/commit/2f6db731cc6c873a08aefe31ff81f11c64fe7ded.patch";
+      sha256 = "sha256-PXkaLcFkhOylnzKWcdLvGloqbS1BHMNSr8f46AvuAiM=";
+    })
+  ];
+
   preConfigure = ''
     substituteInPlace qt5/platforminputcontext/CMakeLists.txt \
       --replace \$"{CMAKE_INSTALL_QT5PLUGINDIR}" $out/${qtbase.qtPluginPrefix}
