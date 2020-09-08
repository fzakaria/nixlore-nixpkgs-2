From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/25] mint-x-icons: remove other package and expose from cinnamon namespace
Date: Tue, 08 Sep 2020 00:11:42 +0000
Message-ID: <97408.patch.315be743477a@nixpkgs.nixlore.dev>
In-Reply-To: <97408@nixpkgs.nixlore.dev>
References: <97408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97408/commits/315be743477aaac4a35a3949789059983729e693
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 996bdf7cd41934f83d06f80a79e5a6dce9678b9a)
---
 pkgs/data/icons/mint-x-icons/default.nix | 52 ------------------------
 pkgs/top-level/all-packages.nix          |  4 +-
 2 files changed, 2 insertions(+), 54 deletions(-)
 delete mode 100644 pkgs/data/icons/mint-x-icons/default.nix

diff --git a/pkgs/data/icons/mint-x-icons/default.nix b/pkgs/data/icons/mint-x-icons/default.nix
deleted file mode 100644
index 213ba877dc66..000000000000
--- a/pkgs/data/icons/mint-x-icons/default.nix
+++ /dev/null
@@ -1,52 +0,0 @@
-{ stdenv
-, fetchurl
-, gnome-icon-theme
-, gtk3
-, hicolor-icon-theme
-, humanity-icon-theme
-, ubuntu-themes
-}:
-
-stdenv.mkDerivation rec {
-  pname = "mint-x-icons";
-  version = "1.5.5";
-
-  src = fetchurl {
-    url = "http://packages.linuxmint.com/pool/main/m/${pname}/${pname}_${version}.tar.xz";
-    sha256 = "0nq3si06m98b71f33wism0bvlvib57rm96msf0wx852ginw3a5yd";
-  };
-
-  nativeBuildInputs = [
-    gtk3
-  ];
-
-  propagatedBuildInputs = [
-    gnome-icon-theme
-    hicolor-icon-theme
-    humanity-icon-theme
-    ubuntu-themes # provides the  parent icon theme: ubuntu-mono-dark
-  ];
-
-  dontDropIconThemeCache = true;
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/share/icons
-    cp -vai usr/share/icons/* $out/share/icons
-
-    for theme in $out/share/icons/*; do
-      gtk-update-icon-cache $theme
-    done
-
-    runHook postInstall
-  '';
-
-  meta = with stdenv.lib; {
-    description = "Mint/metal theme based on mintified versions of Clearlooks Revamp, Elementary and Faenza";
-    homepage = "https://github.com/linuxmint/mint-x-icons";
-    license = licenses.gpl3Plus;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ romildo ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e8de40a13e73..c41ab34a83a6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18948,8 +18948,6 @@ in
 
   medio = callPackage ../data/fonts/medio { };
 
-  mint-x-icons = callPackage ../data/icons/mint-x-icons { };
-
   mno16 = callPackage ../data/fonts/mno16 { };
 
   mnist = callPackage ../data/machine-learning/mnist { };
@@ -25399,6 +25397,8 @@ in
 
   cinnamon = recurseIntoAttrs (callPackage ../desktops/cinnamon { });
 
+  inherit (cinnamon) mint-x-icons mint-y-icons;
+
   enlightenment = recurseIntoAttrs (callPackage ../desktops/enlightenment {
     callPackage = newScope pkgs.enlightenment;
   });
