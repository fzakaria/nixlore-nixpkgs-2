From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] zchaff: 2004.5.13 -> 2007.3.12
Date: Sun, 05 Jun 2022 00:44:35 +0000
Message-ID: <176321.patch.d6f311f30619@nixpkgs.nixlore.dev>
In-Reply-To: <176321@nixpkgs.nixlore.dev>
References: <176321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176321/commits/d6f311f306195e77c41dc15dc29068d7e8830faa
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/logic/zchaff/default.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/science/logic/zchaff/default.nix b/pkgs/applications/science/logic/zchaff/default.nix
index 5fd73a8def8d..57f673042dc8 100644
--- a/pkgs/applications/science/logic/zchaff/default.nix
+++ b/pkgs/applications/science/logic/zchaff/default.nix
@@ -1,15 +1,19 @@
-{ lib, clangStdenv, fetchurl }:
+{ lib, clangStdenv, fetchzip }:
 
 clangStdenv.mkDerivation rec {
   pname = "zchaff";
-  version = "2004.5.13";
+  version = "2007.3.12";
 
-  src = fetchurl {
-    url = "https://www.princeton.edu/~chaff/zchaff/zchaff.${version}.tar.gz";
-    sha256 = "sha256-IgOdb2KsFbRV3gPvIPkHa71ixnYRxyx91vt7m0jzIAw=";
+  src = fetchzip {
+    url = "https://www.princeton.edu/~chaff/zchaff/zchaff.64bit.${version}.zip";
+    sha256 = "sha256-88fAtJb7o+Qv2GohTdmquxMEq4oCbiKbqLFmS7zs1Ak=";
   };
 
   patches = [ ./sat_solver.patch ];
+  postPatch = ''
+    substituteInPlace zchaff_solver.cpp --replace "// #define VERIFY_ON" "#define VERIFY_ON"
+  '';
+
   makeFlags = [ "CC=${clangStdenv.cc.targetPrefix}c++" ];
   installPhase= ''
     runHook preInstall
