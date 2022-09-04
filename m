From: "cafkafk" <christinaafk@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Moved opencascade-occt 7.4
Date: Sun, 04 Sep 2022 19:03:00 +0000
Message-ID: <189762.patch.f35a110c4a96@nixpkgs.nixlore.dev>
In-Reply-To: <189762@nixpkgs.nixlore.dev>
References: <189762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189762/commits/f35a110c4a9684f86c5f1f8ed8af030f7b2374a9
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Moved the package into the directory for
the bleeding edge version.
---
 .../libraries/opencascade-occt/7.4.nix        | 29 +++++++++++++++++++
 .../opencascade-occt_7-4/default.nix          | 29 -------------------
 pkgs/top-level/all-packages.nix               |  3 +-
 3 files changed, 31 insertions(+), 30 deletions(-)
 create mode 100644 pkgs/development/libraries/opencascade-occt/7.4.nix
 delete mode 100644 pkgs/development/libraries/opencascade-occt_7-4/default.nix

diff --git a/pkgs/development/libraries/opencascade-occt/7.4.nix b/pkgs/development/libraries/opencascade-occt/7.4.nix
new file mode 100644
index 000000000000..460437ff44f1
--- /dev/null
+++ b/pkgs/development/libraries/opencascade-occt/7.4.nix
@@ -0,0 +1,29 @@
+{ lib, stdenv, fetchurl, fetchpatch, cmake, ninja, tcl, tk,
+  libGL, libGLU, libXext, libXmu, libXi, darwin }:
+
+stdenv.mkDerivation rec {
+  pname = "opencascade-occt_7.4";
+  version = "7.4.0p1";
+  commit = "V${builtins.replaceStrings ["."] ["_"] version}";
+
+  src = fetchurl {
+    name = "occt-${commit}.tar.gz";
+    url = "https://git.dev.opencascade.org/gitweb/?p=occt.git;a=snapshot;h=${commit};sf=tgz";
+    sha256 = "0b9hs3akx1f3hhg4zdip6qdv04ssqqcf9kk12amkidgvsl73z2hs";
+  };
+
+  nativeBuildInputs = [ cmake ninja ];
+  buildInputs = [ tcl tk libGL libGLU libXext libXmu libXi ]
+    ++ lib.optional stdenv.isDarwin darwin.apple_sdk.frameworks.Cocoa;
+
+  meta = with lib; {
+    description = "Open CASCADE Technology, libraries for 3D modeling and numerical simulation";
+    homepage = "https://www.opencascade.org/";
+    license = licenses.lgpl21;  # essentially...
+    # The special exception defined in the file OCCT_LGPL_EXCEPTION.txt
+    # are basically about making the license a little less share-alike.
+    maintainers = with maintainers; [ cafkafk ];
+    platforms = platforms.all;
+  };
+
+}
diff --git a/pkgs/development/libraries/opencascade-occt_7-4/default.nix b/pkgs/development/libraries/opencascade-occt_7-4/default.nix
deleted file mode 100644
index 460437ff44f1..000000000000
--- a/pkgs/development/libraries/opencascade-occt_7-4/default.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{ lib, stdenv, fetchurl, fetchpatch, cmake, ninja, tcl, tk,
-  libGL, libGLU, libXext, libXmu, libXi, darwin }:
-
-stdenv.mkDerivation rec {
-  pname = "opencascade-occt_7.4";
-  version = "7.4.0p1";
-  commit = "V${builtins.replaceStrings ["."] ["_"] version}";
-
-  src = fetchurl {
-    name = "occt-${commit}.tar.gz";
-    url = "https://git.dev.opencascade.org/gitweb/?p=occt.git;a=snapshot;h=${commit};sf=tgz";
-    sha256 = "0b9hs3akx1f3hhg4zdip6qdv04ssqqcf9kk12amkidgvsl73z2hs";
-  };
-
-  nativeBuildInputs = [ cmake ninja ];
-  buildInputs = [ tcl tk libGL libGLU libXext libXmu libXi ]
-    ++ lib.optional stdenv.isDarwin darwin.apple_sdk.frameworks.Cocoa;
-
-  meta = with lib; {
-    description = "Open CASCADE Technology, libraries for 3D modeling and numerical simulation";
-    homepage = "https://www.opencascade.org/";
-    license = licenses.lgpl21;  # essentially...
-    # The special exception defined in the file OCCT_LGPL_EXCEPTION.txt
-    # are basically about making the license a little less share-alike.
-    maintainers = with maintainers; [ cafkafk ];
-    platforms = platforms.all;
-  };
-
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3b60d4b687cc..a56b9a39aae8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20746,9 +20746,10 @@ with pkgs;
   opencascade = callPackage ../development/libraries/opencascade {
     inherit (darwin.apple_sdk.frameworks) OpenCL Cocoa;
   };
+
   opencascade-occt = callPackage ../development/libraries/opencascade-occt { };
 
-  opencascade-occt_7-4 = callPackage ../development/libraries/opencascade-occt_7-4 { };
+  opencascade-occt_7-4 = callPackage ../development/libraries/opencascade-occt/7.4.nix { };
 
   opencl-headers = callPackage ../development/libraries/opencl-headers { };
 
