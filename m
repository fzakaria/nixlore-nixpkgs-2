From: "Matthieu Coudron" <mcoudron@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libcrossguid: 2016-02-21 -> 2019-05-29
Date: Wed, 31 Mar 2021 17:09:08 +0000
Message-ID: <118157.patch.598221a3ffac@nixpkgs.nixlore.dev>
In-Reply-To: <118157@nixpkgs.nixlore.dev>
References: <118157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118157/commits/598221a3ffac397157ce28d2f497286b918a8769
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/libcrossguid/default.nix        | 19 +++++--------------
 1 file changed, 5 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/libraries/libcrossguid/default.nix b/pkgs/development/libraries/libcrossguid/default.nix
index c81dbb86f6a0..ad064df4701a 100644
--- a/pkgs/development/libraries/libcrossguid/default.nix
+++ b/pkgs/development/libraries/libcrossguid/default.nix
@@ -1,29 +1,20 @@
-{ lib, stdenv, fetchFromGitHub, libuuid }:
+{ lib, stdenv, fetchFromGitHub, libuuid, cmake }:
 
 stdenv.mkDerivation rec {
   name = "lib" + pname + "-" + version;
   pname = "crossguid";
-  version = "2016-02-21";
+  version = "2019-05-29";
 
   src = fetchFromGitHub {
     owner = "graeme-hill";
     repo = pname;
-    rev = "8f399e8bd4252be9952f3dfa8199924cc8487ca4";
-    sha256 = "1i29y207qqddvaxbn39pk2fbh3gx8zvdprfp35wasj9rw2wjk3s9";
+    rev = "ca1bf4b810e2d188d04cb6286f957008ee1b7681";
+    sha256 = "sha256-37tKPDo4lukl/aaDWWSQYfsBNEnDjE7t6OnEZjBhcvQ=";
   };
 
+  nativeBuildInputs = [ cmake ];
   buildInputs = [ libuuid ];
 
-  buildPhase = ''
-    $CXX -c guid.cpp -o guid.o $CXXFLAGS -std=c++11 -DGUID_LIBUUID
-    $AR rvs libcrossguid.a guid.o
-  '';
-  installPhase = ''
-    mkdir -p $out/{lib,include}
-    install -D -m644 libcrossguid.a "$out/lib/libcrossguid.a"
-    install -D -m644 guid.h "$out/include/guid.h"
-  '';
-
   meta = with lib; {
     description = "Lightweight cross platform C++ GUID/UUID library";
     license = licenses.mit;
