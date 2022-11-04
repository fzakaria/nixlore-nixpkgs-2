From: "Austin Seipp" <aseipp@pobox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ngspice: 37 -> 38, maintain, build tweaks
Date: Fri, 04 Nov 2022 18:07:58 +0000
Message-ID: <199545.patch.7b4fb9f2bf22@nixpkgs.nixlore.dev>
In-Reply-To: <199545@nixpkgs.nixlore.dev>
References: <199545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199545/commits/7b4fb9f2bf22148d3d1d9c297a98124925f8cb13
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Austin Seipp <aseipp@pobox.com>
---
 .../science/electronics/ngspice/default.nix   | 28 +++++++++++++++----
 1 file changed, 23 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/science/electronics/ngspice/default.nix b/pkgs/applications/science/electronics/ngspice/default.nix
index 15509a62de53..a6aebdc0189a 100644
--- a/pkgs/applications/science/electronics/ngspice/default.nix
+++ b/pkgs/applications/science/electronics/ngspice/default.nix
@@ -1,5 +1,7 @@
 { lib, stdenv
 , fetchurl
+, glibcLocales
+, makeWrapper
 , bison
 , flex
 , readline
@@ -14,23 +16,39 @@
 
 stdenv.mkDerivation rec {
   pname = "ngspice";
-  version = "37";
+  version = "38";
 
   src = fetchurl {
     url = "mirror://sourceforge/ngspice/ngspice-${version}.tar.gz";
-    sha256 = "1gpcic6b6xk3g4956jcsqljf33kj5g43cahmydq6m8rn39sadvlv";
+    hash = "sha256-LD4i9sR7Fl2yQc81U3Ggp1WFQKsq8/i17t7rKJoxfFY=";
   };
 
-  nativeBuildInputs = [ flex bison ];
+  nativeBuildInputs = [ flex bison makeWrapper ];
   buildInputs = [ readline libX11 libICE libXaw libXmu libXext libXt fftw ];
 
-  configureFlags = [ "--enable-x" "--with-x" "--with-readline" "--enable-xspice" "--enable-cider" ];
+  # disable FORTIFY_SOURCE, since apparently the makefile compiles most
+  # modules without optimization, anyway, so it doesn't take effect...
+  hardeningDisable = [ "fortify" ];
+  configureFlags = [
+    "--enable-x"
+    "--with-x"
+    "--with-readline"
+    "--enable-openmp"
+    "--enable-xspice"
+    "--enable-cider"
+  ];
+  enableParallelBuilding = true;
+
+  postFixup = ''
+    wrapProgram $out/bin/ngspice \
+      --set LOCALE_ARCHIVE "${glibcLocales}/lib/locale/locale-archive"
+  '';
 
   meta = with lib; {
     description = "The Next Generation Spice (Electronic Circuit Simulator)";
     homepage = "http://ngspice.sourceforge.net";
     license = with licenses; [ "BSD" gpl2 ];
-    maintainers = with maintainers; [ bgamari rongcuid ];
+    maintainers = with maintainers; [ bgamari rongcuid thoughtpolice ];
     platforms = platforms.unix;
   };
 }
