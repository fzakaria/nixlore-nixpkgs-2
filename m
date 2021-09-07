From: "Hunter Jones" <hjones2199@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kstars: 3.5.3 -> 3.5.4
Date: Tue, 07 Sep 2021 18:05:30 +0000
Message-ID: <137009.patch.bc19f8dd1eac@nixpkgs.nixlore.dev>
In-Reply-To: <137009@nixpkgs.nixlore.dev>
References: <137009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137009/commits/bc19f8dd1eaca6cb0e9af129f1b6815b1b9cffc7
X-GitHub-Login: hjones2199
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/astronomy/kstars/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/science/astronomy/kstars/default.nix b/pkgs/applications/science/astronomy/kstars/default.nix
index 861dc66293ee..cf3ea143cedf 100644
--- a/pkgs/applications/science/astronomy/kstars/default.nix
+++ b/pkgs/applications/science/astronomy/kstars/default.nix
@@ -14,11 +14,11 @@
 
 mkDerivation rec {
   pname = "kstars";
-  version = "3.5.3";
+  version = "3.5.4";
 
   src = fetchurl {
     url = "mirror://kde/stable/kstars/kstars-${version}.tar.xz";
-    sha256 = "sha256-kgUsG2k2YSAAH7ea2qfGw4gON5CFdUoQ3EwOnATXZ5g=";
+    sha256 = "sha256-JCdSYcogvoUmu+vB/vye+6ZMIJqVoScAKreh89dxoDU=";
   };
 
   nativeBuildInputs = [ extra-cmake-modules kdoctools ];
@@ -33,6 +33,11 @@ mkDerivation rec {
     cfitsio indi-full xplanet libnova libraw gsl wcslib stellarsolver
   ];
 
+  # See https://bugs.kde.org/show_bug.cgi?id=439541
+  preConfigure = ''
+    rm po/de/docs/kstars/index.docbook
+  '';
+
   cmakeFlags = [
     "-DINDI_PREFIX=${indi-full}"
     "-DXPLANET_PREFIX=${xplanet}"
