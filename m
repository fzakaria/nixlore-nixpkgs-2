From: "Benjamin Andresen" <b@lambda.icu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] babashka: 0.0.97 -> 0.1.3
Date: Tue, 14 Jul 2020 19:22:40 +0000
Message-ID: <93140.patch.970a51d39b2c@nixpkgs.nixlore.dev>
In-Reply-To: <93140@nixpkgs.nixlore.dev>
References: <93140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93140/commits/970a51d39b2c60340339b1710bf00da4c2fec46e
X-GitHub-Login: bennyandresen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

babashka requires graalvm20 now and we don't have a source-package build
for that yet.

For now depend on graalvm11-ce
---
 pkgs/development/interpreters/clojure/babashka.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/interpreters/clojure/babashka.nix b/pkgs/development/interpreters/clojure/babashka.nix
index c023aa65fdaa..ead87002de59 100644
--- a/pkgs/development/interpreters/clojure/babashka.nix
+++ b/pkgs/development/interpreters/clojure/babashka.nix
@@ -1,25 +1,25 @@
-{ stdenv, fetchurl, graalvm8, glibcLocales }:
+{ stdenv, fetchurl, graalvm11-ce, glibcLocales }:
 
 with stdenv.lib;
 stdenv.mkDerivation rec {
   pname = "babashka";
-  version = "0.0.97";
+  version = "0.1.3";
 
   reflectionJson = fetchurl {
     name = "reflection.json";
     url = "https://github.com/borkdude/${pname}/releases/download/v${version}/${pname}-${version}-reflection.json";
-    sha256 = "1gd9ih9l02n1j9qkbxb36d3cb5sddwvxiw8kkicgc4xig77lsa7z";
+    sha256 = "0hsdckf1gmw3vppnx605yiqz01nyw2wcwq9w3y9w17kxn0ghl4h1";
   };
 
   src = fetchurl {
     url = "https://github.com/borkdude/${pname}/releases/download/v${version}/${pname}-${version}-standalone.jar";
-    sha256 = "08py6bawfrhg90fbcnv2mq4c91g5wa1q2q6zdjy2i1b9q4x1654r";
+    sha256 = "0c2p54b6k6l8p43bxg1hipid7gj1wxvs0k6904531r7lyb5jpw0n";
   };
 
   dontUnpack = true;
 
   LC_ALL = "en_US.UTF-8";
-  nativeBuildInputs = [ graalvm8 glibcLocales ];
+  nativeBuildInputs = [ graalvm11-ce glibcLocales ];
 
   buildPhase = ''
     native-image \
@@ -78,7 +78,7 @@ stdenv.mkDerivation rec {
     '';
     homepage = "https://github.com/borkdude/babashka";
     license = licenses.epl10;
-    platforms = graalvm8.meta.platforms;
-    maintainers = with maintainers; [ bandresen bhougland DerGuteMoritz jlesquembre ];
+    platforms = graalvm11-ce.meta.platforms;
+    maintainers = with maintainers; [ bennyandresen bhougland DerGuteMoritz jlesquembre ];
   };
 }
