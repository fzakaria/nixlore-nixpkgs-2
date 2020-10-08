From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdeconnect is broken in 20.09
Date: Thu, 08 Oct 2020 15:09:14 +0000
Message-ID: <99951.c705635228@nixpkgs.nixlore.dev>
In-Reply-To: <99951@nixpkgs.nixlore.dev>
References: <99951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99951#issuecomment-705635228
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's possible we should update it: https://invent.kde.org/network/kdeconnect-kde/-/tags thought it's not clear whether we should choose `20.08.1` or `1.4.0`. I pushed some new dependencies we'll need in order to update it in https://github.com/NixOS/nixpkgs/pull/99956 . Here's a diff for the kdeconnect update, which doesn't work, hence I didn't push it to https://github.com/NixOS/nixpkgs/pull/99956 : 

```diff
:100644 100644 c3d2feb2fed 1860b66c09e M	pkgs/applications/misc/kdeconnect/default.nix
:100644 100644 eaa37e1fe2a 752c5c50cd5 M	pkgs/top-level/all-packages.nix

diff --git a/pkgs/applications/misc/kdeconnect/default.nix b/pkgs/applications/misc/kdeconnect/default.nix
index c3d2feb2fed..1860b66c09e 100644
--- a/pkgs/applications/misc/kdeconnect/default.nix
+++ b/pkgs/applications/misc/kdeconnect/default.nix
@@ -13,25 +13,45 @@
 , libfakekey
 , libXtst
 , qtx11extras
+, qtmultimedia
 , sshfs
 , makeWrapper
 , kwayland
 , kio
+, kpeoplevcard
+, kpeople
+, kirigami2
+, pulseaudio-qt
 }:
 
 mkDerivation rec {
   pname = "kdeconnect";
-  version = "1.3.5";
+  version = "20.08.1";
 
   src = fetchurl {
-    url = "mirror://kde/stable/${pname}/${version}/${pname}-kde-${version}.tar.xz";
-    sha256 = "02lr3xx5s2mgddac4n3lkgr7ppf1z5m6ajs90rjix0vs8a271kp5";
+    url = "https://download.kde.org/stable/release-service/${version}/src/${pname}-kde-${version}.tar.xz";
+    sha256 = "0s76djgpx08jfmh99c7kx18mnr3w7bv4hdra120nicq89mmy7gwf";
   };
 
   buildInputs = [
-    libfakekey libXtst
-    ki18n kiconthemes kcmutils kconfigwidgets kdbusaddons knotifications
-    qca-qt5 qtx11extras makeWrapper kwayland kio
+    libfakekey
+    libXtst
+    qtmultimedia
+    pulseaudio-qt
+    kpeoplevcard
+    kpeople
+    kirigami2
+    ki18n
+    kiconthemes
+    kcmutils
+    kconfigwidgets
+    kdbusaddons
+    knotifications
+    qca-qt5
+    qtx11extras
+    makeWrapper
+    kwayland
+    kio
   ];
 
   nativeBuildInputs = [ extra-cmake-modules kdoctools ];
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index eaa37e1fe2a..752c5c50cd5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21555,7 +21555,7 @@ in
 
   k4dirstat = libsForQt5.callPackage ../applications/misc/k4dirstat { };
 
-  kdeconnect = libsForQt514.callPackage ../applications/misc/kdeconnect { };
+  kdeconnect = libsForQt5.callPackage ../applications/misc/kdeconnect { };
 
   inherit (kdeFrameworks) kdesu;
 
```

Applying this patch ~~causes [`ld` errors](https://gist.github.com/doronbehar/1089194f5de60d544f5ca486a4825738). Using the same patch but `libsForQt514.callPackage` for kdeconnect is closest I got, but it~~ fails with an unfound `kcmutils_version.h` include.
