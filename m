From: "Armeen Mahdian" <mahdianarmeen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pocketsphinx: 5prealpha -> unstable-2022-02-22
Date: Thu, 21 Apr 2022 17:35:26 +0000
Message-ID: <169609.patch.5e826bad51e2@nixpkgs.nixlore.dev>
In-Reply-To: <169609@nixpkgs.nixlore.dev>
References: <169609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169609/commits/5e826bad51e25f7b8e20e242964ec0e76e147f82
X-GitHub-Login: armeenm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/pocketsphinx/default.nix        | 25 +++++++++++--------
 .../libraries/sphinxbase/default.nix          |  4 +--
 2 files changed, 17 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/libraries/pocketsphinx/default.nix b/pkgs/development/libraries/pocketsphinx/default.nix
index fadc14240831..969723332bdd 100644
--- a/pkgs/development/libraries/pocketsphinx/default.nix
+++ b/pkgs/development/libraries/pocketsphinx/default.nix
@@ -1,28 +1,33 @@
 { lib, stdenv
-, fetchurl
+, fetchFromGitHub
 , sphinxbase
 , pkg-config
-, python27 # >= 2.6
+, python3
 , swig2 # 2.0
+, autoreconfHook
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "pocketsphinx";
-  version = "5prealpha";
+  version = "unstable-2022-02-22";
 
-  src = fetchurl {
-    url = "mirror://sourceforge/cmusphinx/pocketsphinx-${version}.tar.gz";
-    sha256 = "1n9yazzdgvpqgnfzsbl96ch9cirayh74jmpjf7svs4i7grabanzg";
+  src = fetchFromGitHub {
+    owner = "cmusphinx";
+    repo = "pocketsphinx";
+    rev = "5da71f0a05350c923676b02a69423d1291825d5b";
+    hash = "sha256-YZwuVYg8Uqt1gOYXeYC8laRj+IObbuO9f/BjcQKRwkY=";
   };
 
   propagatedBuildInputs = [ sphinxbase ];
 
-  nativeBuildInputs = [ pkg-config ];
-  buildInputs = [ python27 swig2 ];
+  nativeBuildInputs = [ pkg-config autoreconfHook ];
+  buildInputs = [ python3 swig2 ];
+
+  preBuild = "gcc --version";
 
   meta = {
     description = "Voice recognition library written in C";
-    homepage = "http://cmusphinx.sourceforge.net";
+    homepage = "https://cmusphinx.github.io";
     license = lib.licenses.free;
     platforms = lib.platforms.linux;
   };
diff --git a/pkgs/development/libraries/sphinxbase/default.nix b/pkgs/development/libraries/sphinxbase/default.nix
index d37fda57e71c..ed2355a776cb 100644
--- a/pkgs/development/libraries/sphinxbase/default.nix
+++ b/pkgs/development/libraries/sphinxbase/default.nix
@@ -8,7 +8,7 @@
 , multipleOutputs ? false #Uses incomplete features of nix!
 }:
 
-stdenv.mkDerivation (rec {
+stdenv.mkDerivation {
   pname = "sphinxbase";
   version = "unstable-2022-02-21";
 
@@ -40,4 +40,4 @@ stdenv.mkDerivation (rec {
     mkdir -p $headers
     cp -av $out/include $headers
   '';
-}))
+})
