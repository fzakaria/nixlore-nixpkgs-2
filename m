From: "Alexander Shpilkin" <ashpilkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 92/99] fixup 77a4e90b7e2 use upstream fix
Date: Mon, 09 May 2022 08:38:06 +0000
Message-ID: <172150.patch.b06c284494cb@nixpkgs.nixlore.dev>
In-Reply-To: <172150@nixpkgs.nixlore.dev>
References: <172150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172150/commits/b06c284494cb7e5b98cf5cc414186a4e2bbec306
X-GitHub-Login: alexshpilkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/openwebrx/default.nix | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/radio/openwebrx/default.nix b/pkgs/applications/radio/openwebrx/default.nix
index 1276a52d059f..e8a850857381 100644
--- a/pkgs/applications/radio/openwebrx/default.nix
+++ b/pkgs/applications/radio/openwebrx/default.nix
@@ -1,5 +1,5 @@
 { stdenv, lib, buildPythonPackage, buildPythonApplication, fetchFromGitHub
-, pkg-config, cmake, setuptools
+, fetchpatch, pkg-config, cmake, setuptools
 , rtl-sdr, soapysdr-with-plugins, csdr, direwolf
 }:
 
@@ -42,18 +42,20 @@ let
       pkg-config
     ];
 
+    # in master post 0.5.0, see https://github.com/jketterl/owrx_connector/issues/15
+    patches = [
+      (fetchpatch {
+        name = "fix-pkg-config.patch";
+        url = "https://github.com/jketterl/owrx_connector/commit/d42ca00f3dc6870a460b9b91e6fab3c5ed171928.patch";
+        sha256 = "0rcss9djdn7agankn82vwnlacf16d2iqgwlr8iq3rgirzxsvp04p";
+      })
+    ];
+
     buildInputs = [
       rtl-sdr
       soapysdr-with-plugins
     ];
 
-    # https://github.com/jketterl/owrx_connector/issues/15
-    postPatch = ''
-      substituteInPlace src/lib/owrx-connector.pc.in \
-        --replace '$'{exec_prefix}/@CMAKE_INSTALL_LIBDIR@ @CMAKE_INSTALL_FULL_LIBDIR@ \
-        --replace '$'{prefix}/@CMAKE_INSTALL_INCLUDEDIR@ @CMAKE_INSTALL_FULL_INCLUDEDIR@
-    '';
-
     meta = with lib; {
       homepage = "https://github.com/jketterl/owrx_connector";
       description = "A set of connectors that are used by OpenWebRX to interface with SDR hardware";
