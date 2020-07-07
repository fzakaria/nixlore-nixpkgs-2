From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/47] deepin.go-lib: 5.4.5 -> 5.5.0.1
Date: Tue, 07 Jul 2020 19:36:05 +0000
Message-ID: <92625.patch.69bf57f4850a@nixpkgs.nixlore.dev>
In-Reply-To: <92625@nixpkgs.nixlore.dev>
References: <92625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92625/commits/69bf57f4850ab8f5d0f510b25f6afec095a2e2f3
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/deepin/go-lib/default.nix | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/deepin/go-lib/default.nix b/pkgs/desktops/deepin/go-lib/default.nix
index 7129d912e30d..46e919ea9044 100644
--- a/pkgs/desktops/deepin/go-lib/default.nix
+++ b/pkgs/desktops/deepin/go-lib/default.nix
@@ -3,6 +3,8 @@
 , glib
 , xorg
 , gdk-pixbuf
+, glibc
+, isocodes
 , pulseaudio
 , mobile-broadband-provider-info
 , deepin
@@ -10,15 +12,19 @@
 
 stdenv.mkDerivation rec {
   pname = "go-lib";
-  version = "5.4.5";
+  version = "5.5.0.1";
 
   src = fetchFromGitHub {
     owner = "linuxdeepin";
     repo = pname;
     rev = version;
-    sha256 = "021sq7nzvfwsa5ccsb3vdjk53m7cf693xm4wkdkrkf8pja6vz94q";
+    sha256 = "128909as236yn6gf92dfwa08zpj5nl5j7wwk2ixfnqgfir66hnwh";
   };
 
+  nativeBuildInputs = [
+    deepin.setupHook
+  ];
+
   buildInputs = [
     glib
     xorg.libX11
@@ -27,6 +33,15 @@ stdenv.mkDerivation rec {
     mobile-broadband-provider-info
   ];
 
+  postPatch = ''
+    searchHardCodedPaths  # debugging
+
+    fixPath ${glibc} /usr/share/locale/locale.alias locale/locale.go
+    fixPath ${isocodes} /usr/share/xml/iso-codes/iso_3166.xml iso/country.go
+
+    substituteInPlace iso/country.go --replace /usr/share/locale /run/current-system/sw/share/locale
+  '';
+
   installPhase = ''
     mkdir -p $out/share/go/src/pkg.deepin.io/lib
     cp -a * $out/share/go/src/pkg.deepin.io/lib
