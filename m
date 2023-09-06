From: "Niko" <97130632+Nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] maintainers: add knarkzel and nyanbinary
Date: Wed, 06 Sep 2023 18:39:39 +0000
Message-ID: <253680.patch.afc4e83f6caa@nixpkgs.nixlore.dev>
In-Reply-To: <253680@nixpkgs.nixlore.dev>
References: <253680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253680/commits/afc4e83f6caa2804f1d94fb91df1f4bc7f1ede02
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               | 12 +++++
 .../audio/headphones-toolbox/default.nix      | 50 -------------------
 .../by-name/he/headphones-toolbox/package.nix | 47 +++++++++++++++++
 3 files changed, 59 insertions(+), 50 deletions(-)
 delete mode 100644 pkgs/applications/audio/headphones-toolbox/default.nix
 create mode 100644 pkgs/by-name/he/headphones-toolbox/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 508f4b0c87d0..71c12a21e700 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -9199,6 +9199,12 @@
     github = "KnairdA";
     githubId = 498373;
   };
+  knarkzel = {
+    email = "knarkzel@gmail.com";
+    name = "Knarkzel";
+    github = "Knarkzel";
+    githubId = 	85593302;
+  };
   knedlsepp = {
     email = "josef.kemetmueller@gmail.com";
     github = "knedlsepp";
@@ -12690,6 +12696,12 @@
     githubId = 16027994;
     name = "Nathan Viets";
   };
+  nyanbinary = {
+    email = "vextium@skiff.com";
+    github = "nyabinary";
+    githubId = 97130632;
+    name = "Niko";
+  };
   nyanloutre = {
     email = "paul@nyanlout.re";
     github = "nyanloutre";
diff --git a/pkgs/applications/audio/headphones-toolbox/default.nix b/pkgs/applications/audio/headphones-toolbox/default.nix
deleted file mode 100644
index 4e076d55db7e..000000000000
--- a/pkgs/applications/audio/headphones-toolbox/default.nix
+++ /dev/null
@@ -1,50 +0,0 @@
-{ lib
-, stdenv
-, dpkg
-, fetchurl
-, autoPatchelfHook
-, webkitgtk
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  name = "headphones-toolbox";
-  version = "0.0.3";
-
-  src = fetchurl {
-    url = "https://github.com/george-norton/headphones-toolbox/releases/download/headphones-toolbox-beta-v4r2/ploopy-headphones-toolbox_${finalAttrs.version}_amd64.deb";
-    hash = "sha256-r+ybcD6koSIJ/6cck3RNXmf758sRnhS1Y4kaYCNbveA=";
-  };
-
-  unpackCmd = ''
-    dpkg-deb -x $curSrc source
-  '';
-
-  nativeBuildInputs = [
-    dpkg
-    autoPatchelfHook
-  ];
-
-  buildInputs = [
-    webkitgtk
-  ];
-
-  installPhase = ''
-    runHook preInstall
-    mkdir -p $out/bin
-    mv usr/bin $out
-    mv usr/lib $out
-    mv usr/share $out
-
-    runHook postInstall
-  '';
-
-  meta = with lib; {
-    description = "A UI for configuring Ploopy Headphones";
-    homepage = "https://github.com/george-norton/headphones-toolbox";
-    maintainers = with maintainers; [ knarkzel nyanbinary ];
-    license = licenses.gpl3Only;
-    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
-    platforms = [ "x86_64-linux" ];
-    mainProgram = "headphones-toolbox";
-  };
-})
diff --git a/pkgs/by-name/he/headphones-toolbox/package.nix b/pkgs/by-name/he/headphones-toolbox/package.nix
new file mode 100644
index 000000000000..c866bf9349b6
--- /dev/null
+++ b/pkgs/by-name/he/headphones-toolbox/package.nix
@@ -0,0 +1,47 @@
+{ lib
+, stdenv
+, dpkg
+, fetchurl
+, autoPatchelfHook
+, webkitgtk
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  name = "headphones-toolbox";
+  version = "0.0.3";
+
+  src = fetchurl {
+    url = "https://github.com/george-norton/headphones-toolbox/releases/download/headphones-toolbox-beta-v4r2/ploopy-headphones-toolbox_${finalAttrs.version}_amd64.deb";
+    hash = "sha256-r+ybcD6koSIJ/6cck3RNXmf758sRnhS1Y4kaYCNbveA=";
+  };
+
+
+  nativeBuildInputs = [
+    dpkg
+    autoPatchelfHook
+  ];
+
+  buildInputs = [
+    webkitgtk
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/bin
+    mv usr/bin $out
+    mv usr/lib $out
+    mv usr/share $out
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "A UI for configuring Ploopy Headphones";
+    homepage = "https://github.com/george-norton/headphones-toolbox";
+    maintainers = with maintainers; [ knarkzel nyanbinary ];
+    license = licenses.gpl3Only;
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    platforms = [ "x86_64-linux" ];
+    mainProgram = "headphones-toolbox";
+  };
+})
