From: "Masanori Ogino" <167209+omasanori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] maxima: use stdenv.mkDerivation rec
Date: Tue, 27 Oct 2020 20:58:29 +0000
Message-ID: <101876.patch.cc725aa59c38@nixpkgs.nixlore.dev>
In-Reply-To: <101876@nixpkgs.nixlore.dev>
References: <101876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101876/commits/cc725aa59c38bf514f8f0272707f8af46c0c5b2d
X-GitHub-Login: omasanori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Masanori Ogino <167209+omasanori@users.noreply.github.com>
---
 .../applications/science/math/maxima/default.nix | 16 +++++++---------
 1 file changed, 7 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/science/math/maxima/default.nix b/pkgs/applications/science/math/maxima/default.nix
index b7226da0ffaf..28ab6cdfca23 100644
--- a/pkgs/applications/science/math/maxima/default.nix
+++ b/pkgs/applications/science/math/maxima/default.nix
@@ -27,9 +27,6 @@
 assert withSbcl != withEcl;
 
 let
-  name    = "maxima";
-  version = "5.42.2";
-
   searchPath = stdenv.lib.makeBinPath ([
   ] ++ stdenv.lib.optionals withSbcl [
     sbcl
@@ -43,13 +40,14 @@ let
     gnuplot
   ]);
 
-in
-stdenv.mkDerivation ({
-  inherit version;
-  name = "${name}-${version}";
+in stdenv.mkDerivation rec {
+
+  pname   = "maxima";
+  version = "5.42.2";
+  name    = "${pname}-${version}";
 
   src = fetchurl {
-    url = "mirror://sourceforge/${name}/${name}-${version}.tar.gz";
+    url = "mirror://sourceforge/${pname}/${name}.tar.gz";
     sha256 = "0kdncy6137sg3rradirxzj10mkcvafxd892zlclwhr9sa7b12zhn";
   };
 
@@ -131,4 +129,4 @@ stdenv.mkDerivation ({
     platforms = stdenv.lib.platforms.unix;
     maintainers = [ stdenv.lib.maintainers.peti ];
   };
-})
+}
