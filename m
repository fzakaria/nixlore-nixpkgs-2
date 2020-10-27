From: "Masanori Ogino" <167209+omasanori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] maxima: use stdenv.mkDerivation rec
Date: Tue, 27 Oct 2020 08:47:19 +0000
Message-ID: <101830.patch.ee172b1c27c6@nixpkgs.nixlore.dev>
In-Reply-To: <101830@nixpkgs.nixlore.dev>
References: <101830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101830/commits/ee172b1c27c639e49aecb3f7949f048f8c8379f6
X-GitHub-Login: omasanori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Masanori Ogino <167209+omasanori@users.noreply.github.com>
---
 pkgs/applications/science/math/maxima/default.nix | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/science/math/maxima/default.nix b/pkgs/applications/science/math/maxima/default.nix
index 195271a369cd..c523f75e9837 100644
--- a/pkgs/applications/science/math/maxima/default.nix
+++ b/pkgs/applications/science/math/maxima/default.nix
@@ -10,9 +10,6 @@
 assert withSbcl != withEcl;
 
 let
-  name    = "maxima";
-  version = "5.42.2";
-
   searchPath = stdenv.lib.makeBinPath ([
   ] ++ stdenv.lib.optionals withSbcl [
     sbcl
@@ -27,12 +24,13 @@ let
   ]);
 
 in
-stdenv.mkDerivation ({
-  inherit version;
-  name = "${name}-${version}";
+stdenv.mkDerivation rec {
+  pname = "maxima";
+  version = "5.42.2";
+  name = "${pname}-${version}";
 
   src = fetchurl {
-    url = "mirror://sourceforge/${name}/${name}-${version}.tar.gz";
+    url = "mirror://sourceforge/${pname}/${name}.tar.gz";
     sha256 = "0kdncy6137sg3rradirxzj10mkcvafxd892zlclwhr9sa7b12zhn";
   };
 
@@ -123,4 +121,4 @@ stdenv.mkDerivation ({
     platforms = stdenv.lib.platforms.unix;
     maintainers = [ stdenv.lib.maintainers.peti ];
   };
-})
+}
