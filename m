From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/24] clex: move to applications/file-managers
Date: Mon, 27 Jun 2022 03:17:49 +0000
Message-ID: <179279.patch.f47027dfd0cf@nixpkgs.nixlore.dev>
In-Reply-To: <179279@nixpkgs.nixlore.dev>
References: <179279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179279/commits/f47027dfd0cf76bae4b4c59511f0a2153b6a5e86
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../file-managers/clex/default.nix            | 29 +++++++++++++++++++
 pkgs/tools/misc/clex/default.nix              | 29 -------------------
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 30 insertions(+), 30 deletions(-)
 create mode 100644 pkgs/applications/file-managers/clex/default.nix
 delete mode 100644 pkgs/tools/misc/clex/default.nix

diff --git a/pkgs/applications/file-managers/clex/default.nix b/pkgs/applications/file-managers/clex/default.nix
new file mode 100644
index 000000000000..a2ac0df9801d
--- /dev/null
+++ b/pkgs/applications/file-managers/clex/default.nix
@@ -0,0 +1,29 @@
+{ lib, stdenv, fetchurl, ncurses }:
+
+stdenv.mkDerivation rec {
+  pname = "clex";
+  version = "4.6.patch10";
+
+  src = fetchurl {
+    sha256 = "03niihqk57px7rm2c84qira5jm5vw8lj5s58dximk0w5gsis4fhw";
+    url = "${meta.homepage}/download/${pname}-${version}.tar.gz";
+  };
+
+  buildInputs = [ ncurses ];
+
+  enableParallelBuilding = true;
+
+  meta = with lib; {
+    description = "File manager with full-screen terminal interface";
+    longDescription = ''
+      CLEX (pronounced KLEKS) displays directory contents including the file
+      status details and provides features like command history, filename
+      insertion, or name completion in order to help users to create commands
+      to be executed by the shell. There are no built-in commands, CLEX is an
+      add-on to your favorite shell.
+    '';
+    homepage = "http://www.clex.sk";
+    license = licenses.gpl2Plus;
+    platforms = with platforms; linux ++ darwin;
+  };
+}
diff --git a/pkgs/tools/misc/clex/default.nix b/pkgs/tools/misc/clex/default.nix
deleted file mode 100644
index a2ac0df9801d..000000000000
--- a/pkgs/tools/misc/clex/default.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{ lib, stdenv, fetchurl, ncurses }:
-
-stdenv.mkDerivation rec {
-  pname = "clex";
-  version = "4.6.patch10";
-
-  src = fetchurl {
-    sha256 = "03niihqk57px7rm2c84qira5jm5vw8lj5s58dximk0w5gsis4fhw";
-    url = "${meta.homepage}/download/${pname}-${version}.tar.gz";
-  };
-
-  buildInputs = [ ncurses ];
-
-  enableParallelBuilding = true;
-
-  meta = with lib; {
-    description = "File manager with full-screen terminal interface";
-    longDescription = ''
-      CLEX (pronounced KLEKS) displays directory contents including the file
-      status details and provides features like command history, filename
-      insertion, or name completion in order to help users to create commands
-      to be executed by the shell. There are no built-in commands, CLEX is an
-      add-on to your favorite shell.
-    '';
-    homepage = "http://www.clex.sk";
-    license = licenses.gpl2Plus;
-    platforms = with platforms; linux ++ darwin;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 963a2a02f5e7..98242d8cd702 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4996,7 +4996,7 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) Foundation;
   };
 
-  clex = callPackage ../tools/misc/clex { };
+  clex = callPackage ../applications/file-managers/clex { };
 
   client-ip-echo = callPackage ../servers/misc/client-ip-echo { };
 
