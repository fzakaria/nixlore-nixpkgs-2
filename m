From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/26] geogebra6: remove
Date: Fri, 18 Nov 2022 13:38:39 +0000
Message-ID: <201768.patch.c7b493c2e7cc@nixpkgs.nixlore.dev>
In-Reply-To: <201768@nixpkgs.nixlore.dev>
References: <201768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201768/commits/c7b493c2e7cc74d3ea4fb8f1692cd9bef37d4ad2
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/math/geogebra/geogebra6.nix       | 77 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 pkgs/top-level/all-packages.nix               |  3 -
 3 files changed, 1 insertion(+), 80 deletions(-)
 delete mode 100644 pkgs/applications/science/math/geogebra/geogebra6.nix

diff --git a/pkgs/applications/science/math/geogebra/geogebra6.nix b/pkgs/applications/science/math/geogebra/geogebra6.nix
deleted file mode 100644
index de75e558dc67..000000000000
--- a/pkgs/applications/science/math/geogebra/geogebra6.nix
+++ /dev/null
@@ -1,77 +0,0 @@
-{ lib, stdenv, unzip, fetchurl, electron, makeWrapper, geogebra }:
-let
-  pname = "geogebra";
-  version = "6-0-723-0";
-
-  srcIcon = geogebra.srcIcon;
-  desktopItem = geogebra.desktopItem;
-
-  meta = with lib; geogebra.meta // {
-    license = licenses.geogebra;
-    maintainers = with maintainers; [ voidless sikmir ];
-    platforms = with platforms; linux ++ darwin;
-  };
-
-  linuxPkg = stdenv.mkDerivation {
-    inherit pname version meta;
-
-    src = fetchurl {
-      urls = [
-        "https://download.geogebra.org/installers/6.0/GeoGebra-Linux64-Portable-${version}.zip"
-        "https://web.archive.org/web/20220807022226/https://download.geogebra.org/installers/6.0/GeoGebra-Linux64-Portable-${version}.zip"
-      ];
-      sha256 = "f0b8a5bdadd3599489872ffe8e0bfd9e42ce3d28b1f6072001cc74f7d3e9e647";
-    };
-
-    dontConfigure = true;
-    dontBuild = true;
-
-    nativeBuildInputs = [
-      unzip
-      makeWrapper
-    ];
-
-    unpackPhase = ''
-      unzip $src
-    '';
-
-    installPhase = ''
-      mkdir -p $out/libexec/geogebra/ $out/bin
-      cp -r GeoGebra-linux-x64/{resources,locales} "$out/"
-      makeWrapper ${lib.getBin electron}/bin/electron $out/bin/geogebra --add-flags "$out/resources/app"
-      install -Dm644 "${desktopItem}/share/applications/"* \
-        -t $out/share/applications/
-
-      install -Dm644 "${srcIcon}" \
-        "$out/share/icons/hicolor/scalable/apps/geogebra.svg"
-    '';
-  };
-
-  darwinPkg = stdenv.mkDerivation {
-    inherit pname version;
-
-    src = fetchurl {
-      urls = [
-        "https://download.geogebra.org/installers/6.0/GeoGebra-Classic-6-MacOS-Portable-${version}.zip"
-        "https://web.archive.org/web/20220807022337/https://download.geogebra.org/installers/6.0/GeoGebra-Classic-6-MacOS-Portable-${version}.zip"
-      ];
-      sha256 = "463ca067c5187e0b639b72bef577b2f1bf73c394c9a1a88071c547e3e1c1888c";
-    };
-
-    dontUnpack = true;
-
-    nativeBuildInputs = [ unzip ];
-
-    installPhase = ''
-      install -dm755 $out/Applications
-      unzip $src -d $out/Applications
-    '';
-
-    meta = meta // {
-      sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    };
-  };
-in
-if stdenv.isDarwin
-then darwinPkg
-else linuxPkg
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 61a3f1ee710a..51b1a77bfa15 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -494,6 +494,7 @@ mapAliases ({
   gdal_1_11 = throw "gdal_1_11 was removed. Use gdal instead"; # Added 2021-04-03
   gdb-multitarget = throw "'gdb-multitarget' has been renamed to/replaced by 'gdb'"; # Converted to throw 2022-02-22
   gdk_pixbuf = throw "'gdk_pixbuf' has been renamed to/replaced by 'gdk-pixbuf'"; # Converted to throw 2022-02-22
+  geogebra6 = throw "geogebra6 been removed, because it depended on an insecure version of electron"; # added 2022-11-18
   getmail = throw "getmail has been removed from nixpkgs, migrate to getmail6"; # Added 2022-01-12
   gettextWithExpat = throw "'gettextWithExpat' has been renamed to/replaced by 'gettext'"; # Converted to throw 2022-02-22
   gfm = throw "gfm has been removed"; # Added 2021-01-15
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ab28e3dc03a0..878ecd96232f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -36097,9 +36097,6 @@ with pkgs;
   gap-full = lowPrio (gap.override { packageSet = "full"; });
 
   geogebra = callPackage ../applications/science/math/geogebra { };
-  geogebra6 = callPackage ../applications/science/math/geogebra/geogebra6.nix {
-    electron = electron_14;
-   };
 
   maxima = callPackage ../applications/science/math/maxima {
     lisp-compiler = sbcl;
