From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lcms2: 2.13.1 -> 2.14
Date: Thu, 29 Dec 2022 22:10:49 +0000
Message-ID: <208291.patch.b4fd6c48c027@nixpkgs.nixlore.dev>
In-Reply-To: <208291@nixpkgs.nixlore.dev>
References: <208291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208291/commits/b4fd6c48c02789381f8e3eb53bf6820de566ccd8
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/lcms2/default.nix | 26 +++++++++++++-------
 1 file changed, 17 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/libraries/lcms2/default.nix b/pkgs/development/libraries/lcms2/default.nix
index 14579bc59156..ea07517426c2 100644
--- a/pkgs/development/libraries/lcms2/default.nix
+++ b/pkgs/development/libraries/lcms2/default.nix
@@ -1,24 +1,32 @@
-{ lib, stdenv, fetchurl, libtiff, libjpeg, zlib }:
+{ lib, stdenv, fetchFromGitHub, libtiff, libjpeg, nix-update-script, zlib }:
 
 stdenv.mkDerivation rec {
   pname = "lcms2";
-  version = "2.13.1";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/lcms/${pname}-${version}.tar.gz";
-    sha256 = "sha256-1HPnlueyfFrwG9bRVS1CtFtDRX5xgs6ZA/OLt0ggO4g=";
-  };
+  version = "2.14";
 
   outputs = [ "bin" "dev" "out" ];
 
+  src = fetchFromGitHub {
+    owner = "mm2";
+    repo = "Little-CMS";
+    rev = "lcms${version}";
+    sha256 = "sha256-E4D25wRUPNvcaCR9Hx72Hfsb3sc7P5yb8EgfExFxZFg=";
+  };
+
   propagatedBuildInputs = [ libtiff libjpeg zlib ];
 
   # See https://trac.macports.org/ticket/60656
-  LDFLAGS = if stdenv.hostPlatform.isDarwin then "-Wl,-w" else null;
+  LDFLAGS = lib.optionalString stdenv.hostPlatform.isDarwin "-Wl,-w";
+
+  passthru.updateScript = nix-update-script {
+    attrPath = pname;
+    extraArgs = [ "--version-regex" "lcms([0-9.]+)" ];
+  };
 
   meta = with lib; {
     description = "Color management engine";
-    homepage = "http://www.littlecms.com/";
+    homepage = "https://www.littlecms.com";
+    changelog = "https://github.com/mm2/Little-CMS/blob/lcms${version}/ChangeLog";
     license = licenses.mit;
     platforms = platforms.all;
   };
