From: "toonn" <toonn@toonn.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/15] joypixels: Move assert to allow override
Date: Fri, 07 Aug 2020 20:20:24 +0000
Message-ID: <94892.patch.fd653b992ac9@nixpkgs.nixlore.dev>
In-Reply-To: <94892@nixpkgs.nixlore.dev>
References: <94892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94892/commits/fd653b992ac92a758b85b9da83d817594b218493
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By moving the assert concerning license acceptance into the src
attribute license acceptance can be expressed with an override,
`joypixels.override { acceptLicense = true; }`.
---
 pkgs/data/fonts/joypixels/default.nix | 53 ++++++++++++++-------------
 1 file changed, 27 insertions(+), 26 deletions(-)

diff --git a/pkgs/data/fonts/joypixels/default.nix b/pkgs/data/fonts/joypixels/default.nix
index 64d5973710a4..128fd69ced15 100644
--- a/pkgs/data/fonts/joypixels/default.nix
+++ b/pkgs/data/fonts/joypixels/default.nix
@@ -34,40 +34,41 @@ let inherit (stdenv.hostPlatform.parsed) kernel;
       free = false;
     };
 
-in
+    throwLicense = throw ''
+      Use of the JoyPixels font requires acceptance of the license.
+        - ${joypixels-free-license.fullName} [1]
+        - ${joypixels-license-appendix.fullName} [2]
 
-assert !acceptLicense -> throw ''
-  Use of the JoyPixels font requires acceptance of the license.
-    - ${joypixels-free-license.fullName} [1]
-    - ${joypixels-license-appendix.fullName} [2]
+      You can express acceptance by setting acceptLicense to true in your
+      configuration. Note that this is not a free license so it requires allowing
+      unfree licenses.
 
-  You can express acceptance by setting acceptLicense to true in your
-  configuration. Note that this is not a free license so it requires allowing
-  unfree licenses.
+      configuration.nix:
+        nixpkgs.config.allowUnfree = true;
+        nixpkgs.config.joypixels.acceptLicense = true;
+      
+      config.nix:
+        allowUnfree = true;
+        joypixels.acceptLicense = true;
 
-  configuration.nix:
-    nixpkgs.config.allowUnfree = true;
-    nixpkgs.config.joypixels.acceptLicense = true;
-  
-  config.nix:
-    allowUnfree = true;
-    joypixels.acceptLicense = true;
+      [1]: ${joypixels-free-license.url}
+      [2]: ${joypixels-license-appendix.url}
+    '';
 
-  [1]: ${joypixels-free-license.url}
-  [2]: ${joypixels-license-appendix.url}
-'';
+in
 
 stdenv.mkDerivation rec {
   pname = "joypixels";
   version = "6.0.0";
 
-  src = with systemSpecific; fetchurl {
-    inherit name;
-    url = "https://cdn.joypixels.com/distributions/${systemTag}/font/${version}/${fontFile}";
-    sha256 = {
-      darwin = "043980g0dlp8vd4qkbx6298fwz8ns0iwbxm0f8czd9s7n2xm4npq";
-    }.${kernel.name} or "1vxqsqs93g4jyp01r47lrpcm0fmib2n1vysx32ksmfxmprimb75s";
-  };
+  src = assert !acceptLicense -> throwLicense;
+    with systemSpecific; fetchurl {
+      inherit name;
+      url = "https://cdn.joypixels.com/distributions/${systemTag}/font/${version}/${fontFile}";
+      sha256 = {
+        darwin = "043980g0dlp8vd4qkbx6298fwz8ns0iwbxm0f8czd9s7n2xm4npq";
+      }.${kernel.name} or "1vxqsqs93g4jyp01r47lrpcm0fmib2n1vysx32ksmfxmprimb75s";
+    };
 
   dontUnpack = true;
 
@@ -85,7 +86,7 @@ stdenv.mkDerivation rec {
     homepage = "https://www.joypixels.com/fonts";
     license = let free-license = joypixels-free-license;
                   appendix = joypixels-license-appendix;
-      in {
+      in with systemSpecific; {
         spdxId = "LicenseRef-JoyPixels-Free-6.0-with-${capitalized}-Appendix";
         fullName = "${free-license.fullName} with ${appendix.fullName}";
         url = free-license.url;
