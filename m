From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] cimg: migrate to by-name
Date: Mon, 09 Oct 2023 14:27:07 +0000
Message-ID: <259998.patch.f8b21b2ce57c@nixpkgs.nixlore.dev>
In-Reply-To: <259998@nixpkgs.nixlore.dev>
References: <259998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259998/commits/f8b21b2ce57c7f45b4972ff5f34187c0ced4f9af
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ci/cimg/package.nix            | 54 +++++++++++++++++++++
 pkgs/development/libraries/cimg/default.nix | 54 ---------------------
 pkgs/top-level/all-packages.nix             |  2 -
 3 files changed, 54 insertions(+), 56 deletions(-)
 create mode 100644 pkgs/by-name/ci/cimg/package.nix
 delete mode 100644 pkgs/development/libraries/cimg/default.nix

diff --git a/pkgs/by-name/ci/cimg/package.nix b/pkgs/by-name/ci/cimg/package.nix
new file mode 100644
index 000000000000..4ef014bfa521
--- /dev/null
+++ b/pkgs/by-name/ci/cimg/package.nix
@@ -0,0 +1,54 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, gmic
+, gmic-qt
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "cimg";
+  version = "3.2.6";
+
+  src = fetchFromGitHub {
+    owner = "GreycLab";
+    repo = "CImg";
+    rev = "v.${finalAttrs.version}";
+    hash = "sha256-HEqjvL16Ca3Al3I6VK50CU6zHFj9Nn/SAXXCfRU4rgo=";
+  };
+
+  outputs = [ "out" "doc" ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -dm 755 $out/include/CImg/plugins $doc/share/doc/cimg/examples
+    install -m 644 CImg.h $out/include/
+    cp -dr --no-preserve=ownership plugins/* $out/include/CImg/plugins/
+    cp -dr --no-preserve=ownership examples/* $doc/share/doc/cimg/examples/
+    cp README.txt $doc/share/doc/cimg/
+
+    runHook postInstall
+  '';
+
+  passthru.tests = {
+    # Needs to update them all in lockstep.
+    inherit gmic gmic-qt;
+  };
+
+  meta = {
+    homepage = "http://cimg.eu/";
+    description = "A small, open source, C++ toolkit for image processing";
+    longDescription = ''
+      CImg stands for Cool Image. It is easy to use, efficient and is intended
+      to be a very pleasant toolbox to design image processing algorithms in
+      C++. Due to its generic conception, it can cover a wide range of image
+      processing applications.
+    '';
+    license = lib.licenses.cecill-c;
+    maintainers = [
+      lib.maintainers.AndersonTorres
+      lib.maintainers.lilyinstarlight
+    ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/development/libraries/cimg/default.nix b/pkgs/development/libraries/cimg/default.nix
deleted file mode 100644
index 4ef014bfa521..000000000000
--- a/pkgs/development/libraries/cimg/default.nix
+++ /dev/null
@@ -1,54 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, gmic
-, gmic-qt
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "cimg";
-  version = "3.2.6";
-
-  src = fetchFromGitHub {
-    owner = "GreycLab";
-    repo = "CImg";
-    rev = "v.${finalAttrs.version}";
-    hash = "sha256-HEqjvL16Ca3Al3I6VK50CU6zHFj9Nn/SAXXCfRU4rgo=";
-  };
-
-  outputs = [ "out" "doc" ];
-
-  installPhase = ''
-    runHook preInstall
-
-    install -dm 755 $out/include/CImg/plugins $doc/share/doc/cimg/examples
-    install -m 644 CImg.h $out/include/
-    cp -dr --no-preserve=ownership plugins/* $out/include/CImg/plugins/
-    cp -dr --no-preserve=ownership examples/* $doc/share/doc/cimg/examples/
-    cp README.txt $doc/share/doc/cimg/
-
-    runHook postInstall
-  '';
-
-  passthru.tests = {
-    # Needs to update them all in lockstep.
-    inherit gmic gmic-qt;
-  };
-
-  meta = {
-    homepage = "http://cimg.eu/";
-    description = "A small, open source, C++ toolkit for image processing";
-    longDescription = ''
-      CImg stands for Cool Image. It is easy to use, efficient and is intended
-      to be a very pleasant toolbox to design image processing algorithms in
-      C++. Due to its generic conception, it can cover a wide range of image
-      processing applications.
-    '';
-    license = lib.licenses.cecill-c;
-    maintainers = [
-      lib.maintainers.AndersonTorres
-      lib.maintainers.lilyinstarlight
-    ];
-    platforms = lib.platforms.unix;
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 570a013cdaca..2bdcc2839cf1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5569,8 +5569,6 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) Cocoa;
   };
 
-  cimg = callPackage  ../development/libraries/cimg { };
-
   gmic-qt = libsForQt5.callPackage ../tools/graphics/gmic-qt { };
 
   gpg-tui = callPackage ../tools/security/gpg-tui {
