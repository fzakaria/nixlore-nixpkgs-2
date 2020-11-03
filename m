From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/37] pythonPackages.hidapi: fix expression
Date: Tue, 03 Nov 2020 11:05:57 +0000
Message-ID: <102613.patch.74e16e9404de@nixpkgs.nixlore.dev>
In-Reply-To: <102613@nixpkgs.nixlore.dev>
References: <102613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102613/commits/74e16e9404ded3b1c9a5ec152f514f0e64cfa7ab
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/hidapi/default.nix           | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/hidapi/default.nix b/pkgs/development/python-modules/hidapi/default.nix
index 9e9aac69e190..0aee3058206b 100644
--- a/pkgs/development/python-modules/hidapi/default.nix
+++ b/pkgs/development/python-modules/hidapi/default.nix
@@ -9,10 +9,19 @@ buildPythonPackage rec {
     sha256 = "27c04d42a7187becf7a8309d4846aa4f235ac8b7dafd758335b109f5cbd3b962";
   };
 
-  requiredPythonModules =
-    stdenv.lib.optionals stdenv.isLinux [ libusb1 udev ] ++
-    stdenv.lib.optionals stdenv.isDarwin [ darwin.IOKit darwin.apple_sdk.frameworks.CoreFoundation ] ++
-    [ cython ];
+  buildInputs = [
+    libusb1
+    udev 
+  ];
+
+  nativeBuildInputs = [
+    cython
+  ];
+
+  requiredPythonModules = [
+  ] ++ stdenv.lib.optionals stdenv.isDarwin [
+    darwin.IOKit darwin.apple_sdk.frameworks.CoreFoundation
+  ];
 
   # Fix the USB backend library lookup
   postPatch = stdenv.lib.optionalString stdenv.isLinux ''
