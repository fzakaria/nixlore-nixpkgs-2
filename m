From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kst: remove broken
Date: Tue, 06 Oct 2020 16:26:36 +0000
Message-ID: <99877.patch.c8beb0572798@nixpkgs.nixlore.dev>
In-Reply-To: <99877@nixpkgs.nixlore.dev>
References: <99877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99877/commits/c8beb0572798a2e57dd1349dad703fdd5d6b941e
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/kst/default.nix | 32 -----------------------------
 pkgs/top-level/all-packages.nix     |  2 --
 2 files changed, 34 deletions(-)
 delete mode 100644 pkgs/tools/graphics/kst/default.nix

diff --git a/pkgs/tools/graphics/kst/default.nix b/pkgs/tools/graphics/kst/default.nix
deleted file mode 100644
index 9c0c8bae49b7..000000000000
--- a/pkgs/tools/graphics/kst/default.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{ stdenv, fetchurl, cmake, pkgconfig
-, qtbase, gsl, getdata, netcdf, muparser, matio
-}:
-stdenv.mkDerivation rec {
-  name = "Kst-2.0.8";
-  src = fetchurl {
-    url = "mirror://sourceforge/kst/${name}.tar.gz";
-    sha256 = "1ihqmwqw0h2p7hn5shd8iwb0gd4axybs60lgw22ijxqh6wzgvyyf";
-  };
-
-  nativeBuildInputs = [ cmake pkgconfig ];
-  buildInputs = [ qtbase gsl getdata netcdf muparser matio ];
-
-  cmakeFlags = [ "-Dkst_qt5=1" "-Dkst_release=1" ];
-
-  postInstall = ''
-    mkdir -p $out
-    for d in bin lib share
-    do
-      cp -r INSTALLED/$d $out/
-    done
-  '';
-
-  meta = with stdenv.lib; {
-    description = "Real-time large-dataset viewing and plotting tool";
-    homepage = "https://kst-plot.kde.org/";
-    license = licenses.gpl2;
-    platforms = platforms.all;
-    maintainers = [ maintainers.vbgl ];
-    broken = true;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 60f13ff9ec37..9143246b6095 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4860,8 +4860,6 @@ in
 
   ksmoothdock = libsForQt514.callPackage ../applications/misc/ksmoothdock { };
 
-  kst = libsForQt514.callPackage ../tools/graphics/kst { gsl = gsl_1; };
-
   kstars = libsForQt514.callPackage ../applications/science/astronomy/kstars { };
 
   kytea = callPackage ../tools/text/kytea { };
