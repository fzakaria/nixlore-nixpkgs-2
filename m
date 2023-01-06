From: "rnhmjoj" <rnhmjoj@inventati.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bdf2psf: 1.211 -> 1.215
Date: Fri, 06 Jan 2023 22:59:11 +0000
Message-ID: <209391.patch.d0178489812e@nixpkgs.nixlore.dev>
In-Reply-To: <209391@nixpkgs.nixlore.dev>
References: <209391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209391/commits/d0178489812e5d8edcc8d82bc1440ddbc0a745a2
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/bdf2psf/default.nix | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/tools/misc/bdf2psf/default.nix b/pkgs/tools/misc/bdf2psf/default.nix
index daf0b943af6d..4f0905b5cf71 100644
--- a/pkgs/tools/misc/bdf2psf/default.nix
+++ b/pkgs/tools/misc/bdf2psf/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "bdf2psf";
-  version = "1.211";
+  version = "1.215";
 
   src = fetchurl {
     url = "mirror://debian/pool/main/c/console-setup/bdf2psf_${version}_all.deb";
-    sha256 = "sha256-Kzmqnctc2RUMbU3hVGmcfXFWiZhf5epaaj2eW4nVajU=";
+    sha256 = "+xqxI4qaIJc6z7BcVDcKg4dhc+xH56ZEspWf7UPdHnY=";
   };
 
   nativeBuildInputs = [ dpkg ];
@@ -19,12 +19,14 @@ stdenv.mkDerivation rec {
     dpkg-deb -x $src .
     runHook postUnpack
   '';
-  installPhase = "
+
+  installPhase = ''
     runHook preInstall
-    substituteInPlace usr/bin/bdf2psf --replace /usr/bin/perl ${perl}/bin/perl
-    mv usr $out
+    substituteInPlace usr/bin/bdf2psf --replace /usr/bin/perl "${perl}/bin/perl"
+    rm usr/share/doc/bdf2psf/changelog.gz
+    mv usr "$out"
     runHook postInstall
-  ";
+  '';
 
   meta = with lib; {
     description = "BDF to PSF converter";
@@ -34,6 +36,6 @@ stdenv.mkDerivation rec {
     '';
     license = licenses.gpl2Plus;
     maintainers = with maintainers; [ rnhmjoj vrthra ];
-    platforms = platforms.unix;
+    platforms = platforms.all;
   };
 }
