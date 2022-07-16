From: "Simon Scatton" <simon.scatton@epita.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] criterion: bumped version to 2.4.1, used prebuilt packge
Date: Sat, 16 Jul 2022 21:22:00 +0000
Message-ID: <181765.patch.74530c23540b@nixpkgs.nixlore.dev>
In-Reply-To: <181765@nixpkgs.nixlore.dev>
References: <181765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181765/commits/74530c23540b2a1f4874fc507b02d3c38bf0fcc9
X-GitHub-Login: SDAChess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The criterion package was suffering of bad includes but that is
now fixed using the tarball that is build on the Release page on
Github. This commit also bumps the version from 2.3.3 to 2.4.1.
---
 .../libraries/criterion/default.nix           | 51 ++++++-------------
 1 file changed, 16 insertions(+), 35 deletions(-)

diff --git a/pkgs/development/libraries/criterion/default.nix b/pkgs/development/libraries/criterion/default.nix
index a1e7137d92ab..792113d98ca2 100644
--- a/pkgs/development/libraries/criterion/default.nix
+++ b/pkgs/development/libraries/criterion/default.nix
@@ -1,47 +1,28 @@
-{ lib, stdenv, fetchFromGitHub, boxfort, cmake, libcsptr, pkg-config, gettext
-, dyncall , nanomsg, python3Packages }:
+{ stdenv
+, fetchurl
+, autoPatchelfHook
+}:
 
 stdenv.mkDerivation rec {
-  version = "2.3.3";
+
+  version = "2.4.1";
   pname = "criterion";
 
-  src = fetchFromGitHub {
-    owner = "Snaipe";
-    repo = "Criterion";
-    rev = "v${version}";
-    sha256 = "0y1ay8is54k3y82vagdy0jsa3nfkczpvnqfcjm5n9iarayaxaq8p";
-    fetchSubmodules = true;
+  src = fetchurl {
+    url = "https://github.com/Snaipe/Criterion/releases/download/v${version}/criterion-${version}-linux-x86_64.tar.xz";
+    sha256 = "0907r10bk8wp1pmb0ndsndn5qxaj5nyk8zb6jnwi0vqg0g46p5id";
   };
 
-  nativeBuildInputs = [ cmake pkg-config ];
+  outputs = [ "out" ];
 
-  buildInputs = [
-    boxfort.dev
-    dyncall
-    gettext
-    libcsptr
-    nanomsg
+  nativeBuildInputs = [
+    autoPatchelfHook
   ];
 
-  checkInputs = with python3Packages; [ cram ];
+  sourceRoot = ".";
 
-  cmakeFlags = [ "-DCTESTS=ON" ];
-  doCheck = true;
-  preCheck = ''
-    export LD_LIBRARY_PATH=`pwd`''${LD_LIBRARY_PATH:+:}$LD_LIBRARY_PATH
+  installPhase = ''
+    mkdir $out
+    cp -r criterion-${version}/* $out/
   '';
-  checkTarget = "criterion_tests test";
-
-  outputs = [ "dev" "out" ];
-
-  meta = with lib; {
-    description = "A cross-platform C and C++ unit testing framework for the 21th century";
-    homepage = "https://github.com/Snaipe/Criterion";
-    license = licenses.mit;
-    maintainers = with maintainers; [
-      thesola10
-      Yumasi
-    ];
-    platforms = platforms.unix;
-  };
 }
