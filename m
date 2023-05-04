From: "hacker1024" <hacker1024@users.sourceforge.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flutter: Move package overrides to build-support
Date: Thu, 04 May 2023 09:47:11 +0000
Message-ID: <229861.patch.58c899693f25@nixpkgs.nixlore.dev>
In-Reply-To: <229861@nixpkgs.nixlore.dev>
References: <229861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229861/commits/58c899693f25b2158462dc287020861f018fbd35
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/flutter/default.nix          |  2 +-
 .../flutter/package-overrides/default.nix       |  8 ++++++++
 .../flutter-secure-storage-linux/default.nix    | 17 +++++++++++++++++
 .../package-overrides/handy-window/default.nix  | 14 ++++++++++++++
 .../package-overrides/matrix/default.nix        | 12 ++++++++++++
 .../flutter/package-overrides/olm/default.nix   | 12 ++++++++++++
 .../flutter/package-overrides/default.nix       |  8 --------
 .../flutter-secure-storage-linux/default.nix    | 17 -----------------
 .../package-overrides/handy-window/default.nix  | 14 --------------
 .../package-overrides/matrix/default.nix        | 12 ------------
 .../flutter/package-overrides/olm/default.nix   | 12 ------------
 11 files changed, 64 insertions(+), 64 deletions(-)
 create mode 100644 pkgs/build-support/flutter/package-overrides/default.nix
 create mode 100644 pkgs/build-support/flutter/package-overrides/flutter-secure-storage-linux/default.nix
 create mode 100644 pkgs/build-support/flutter/package-overrides/handy-window/default.nix
 create mode 100644 pkgs/build-support/flutter/package-overrides/matrix/default.nix
 create mode 100644 pkgs/build-support/flutter/package-overrides/olm/default.nix
 delete mode 100644 pkgs/development/compilers/flutter/package-overrides/default.nix
 delete mode 100644 pkgs/development/compilers/flutter/package-overrides/flutter-secure-storage-linux/default.nix
 delete mode 100644 pkgs/development/compilers/flutter/package-overrides/handy-window/default.nix
 delete mode 100644 pkgs/development/compilers/flutter/package-overrides/matrix/default.nix
 delete mode 100644 pkgs/development/compilers/flutter/package-overrides/olm/default.nix

diff --git a/pkgs/build-support/flutter/default.nix b/pkgs/build-support/flutter/default.nix
index abb1c8ac359f..8e2ada1e4d67 100644
--- a/pkgs/build-support/flutter/default.nix
+++ b/pkgs/build-support/flutter/default.nix
@@ -132,7 +132,7 @@ let
     };
   });
 
-  packageOverrideRepository = (callPackage ../../development/compilers/flutter/package-overrides { }) // customPackageOverrides;
+  packageOverrideRepository = (callPackage ./package-overrides { }) // customPackageOverrides;
   productPackages = builtins.filter (package: package.kind != "dev")
     (if autoDepsList
     then builtins.fromJSON (builtins.readFile deps.depsListFile)
diff --git a/pkgs/build-support/flutter/package-overrides/default.nix b/pkgs/build-support/flutter/package-overrides/default.nix
new file mode 100644
index 000000000000..c162929e336a
--- /dev/null
+++ b/pkgs/build-support/flutter/package-overrides/default.nix
@@ -0,0 +1,8 @@
+{ callPackage }:
+
+{
+  flutter_secure_storage_linux = callPackage ./flutter-secure-storage-linux { };
+  handy_window = callPackage ./handy-window { };
+  matrix = callPackage ./matrix { };
+  olm = callPackage ./olm { };
+}
diff --git a/pkgs/build-support/flutter/package-overrides/flutter-secure-storage-linux/default.nix b/pkgs/build-support/flutter/package-overrides/flutter-secure-storage-linux/default.nix
new file mode 100644
index 000000000000..91a61cb6c603
--- /dev/null
+++ b/pkgs/build-support/flutter/package-overrides/flutter-secure-storage-linux/default.nix
@@ -0,0 +1,17 @@
+{ lib
+, pkg-config
+, libsecret
+, jsoncpp
+}:
+
+{ ... }:
+
+{ nativeBuildInputs ? [ ]
+, buildInputs ? [ ]
+, ...
+}:
+
+{
+  nativeBuildInputs = [ pkg-config ] ++ nativeBuildInputs;
+  buildInputs = [ libsecret jsoncpp ] ++ buildInputs;
+}
diff --git a/pkgs/build-support/flutter/package-overrides/handy-window/default.nix b/pkgs/build-support/flutter/package-overrides/handy-window/default.nix
new file mode 100644
index 000000000000..49b5d47487e8
--- /dev/null
+++ b/pkgs/build-support/flutter/package-overrides/handy-window/default.nix
@@ -0,0 +1,14 @@
+{ lib
+, cairo
+, fribidi
+}:
+
+{ ... }:
+
+{ CFLAGS ? ""
+, ...
+}:
+
+{
+  CFLAGS = "${CFLAGS} -isystem ${lib.getOutput "dev" fribidi}/include/fribidi -isystem ${lib.getOutput "dev" cairo}/include";
+}
diff --git a/pkgs/build-support/flutter/package-overrides/matrix/default.nix b/pkgs/build-support/flutter/package-overrides/matrix/default.nix
new file mode 100644
index 000000000000..fb1adafa3208
--- /dev/null
+++ b/pkgs/build-support/flutter/package-overrides/matrix/default.nix
@@ -0,0 +1,12 @@
+{ openssl
+}:
+
+{ ... }:
+
+{ runtimeDependencies ? [ ]
+, ...
+}:
+
+{
+  runtimeDependencies = runtimeDependencies ++ [ openssl ];
+}
diff --git a/pkgs/build-support/flutter/package-overrides/olm/default.nix b/pkgs/build-support/flutter/package-overrides/olm/default.nix
new file mode 100644
index 000000000000..e91e8f393ca7
--- /dev/null
+++ b/pkgs/build-support/flutter/package-overrides/olm/default.nix
@@ -0,0 +1,12 @@
+{ olm
+}:
+
+{ ... }:
+
+{ runtimeDependencies ? [ ]
+, ...
+}:
+
+{
+  runtimeDependencies = runtimeDependencies ++ [ olm ];
+}
diff --git a/pkgs/development/compilers/flutter/package-overrides/default.nix b/pkgs/development/compilers/flutter/package-overrides/default.nix
deleted file mode 100644
index c162929e336a..000000000000
--- a/pkgs/development/compilers/flutter/package-overrides/default.nix
+++ /dev/null
@@ -1,8 +0,0 @@
-{ callPackage }:
-
-{
-  flutter_secure_storage_linux = callPackage ./flutter-secure-storage-linux { };
-  handy_window = callPackage ./handy-window { };
-  matrix = callPackage ./matrix { };
-  olm = callPackage ./olm { };
-}
diff --git a/pkgs/development/compilers/flutter/package-overrides/flutter-secure-storage-linux/default.nix b/pkgs/development/compilers/flutter/package-overrides/flutter-secure-storage-linux/default.nix
deleted file mode 100644
index 91a61cb6c603..000000000000
--- a/pkgs/development/compilers/flutter/package-overrides/flutter-secure-storage-linux/default.nix
+++ /dev/null
@@ -1,17 +0,0 @@
-{ lib
-, pkg-config
-, libsecret
-, jsoncpp
-}:
-
-{ ... }:
-
-{ nativeBuildInputs ? [ ]
-, buildInputs ? [ ]
-, ...
-}:
-
-{
-  nativeBuildInputs = [ pkg-config ] ++ nativeBuildInputs;
-  buildInputs = [ libsecret jsoncpp ] ++ buildInputs;
-}
diff --git a/pkgs/development/compilers/flutter/package-overrides/handy-window/default.nix b/pkgs/development/compilers/flutter/package-overrides/handy-window/default.nix
deleted file mode 100644
index 49b5d47487e8..000000000000
--- a/pkgs/development/compilers/flutter/package-overrides/handy-window/default.nix
+++ /dev/null
@@ -1,14 +0,0 @@
-{ lib
-, cairo
-, fribidi
-}:
-
-{ ... }:
-
-{ CFLAGS ? ""
-, ...
-}:
-
-{
-  CFLAGS = "${CFLAGS} -isystem ${lib.getOutput "dev" fribidi}/include/fribidi -isystem ${lib.getOutput "dev" cairo}/include";
-}
diff --git a/pkgs/development/compilers/flutter/package-overrides/matrix/default.nix b/pkgs/development/compilers/flutter/package-overrides/matrix/default.nix
deleted file mode 100644
index fb1adafa3208..000000000000
--- a/pkgs/development/compilers/flutter/package-overrides/matrix/default.nix
+++ /dev/null
@@ -1,12 +0,0 @@
-{ openssl
-}:
-
-{ ... }:
-
-{ runtimeDependencies ? [ ]
-, ...
-}:
-
-{
-  runtimeDependencies = runtimeDependencies ++ [ openssl ];
-}
diff --git a/pkgs/development/compilers/flutter/package-overrides/olm/default.nix b/pkgs/development/compilers/flutter/package-overrides/olm/default.nix
deleted file mode 100644
index e91e8f393ca7..000000000000
--- a/pkgs/development/compilers/flutter/package-overrides/olm/default.nix
+++ /dev/null
@@ -1,12 +0,0 @@
-{ olm
-}:
-
-{ ... }:
-
-{ runtimeDependencies ? [ ]
-, ...
-}:
-
-{
-  runtimeDependencies = runtimeDependencies ++ [ olm ];
-}
