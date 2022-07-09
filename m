From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lib7zip: init at unstable-2021-05-26
Date: Sat, 09 Jul 2022 09:27:17 +0000
Message-ID: <180831.patch.38a436210bbd@nixpkgs.nixlore.dev>
In-Reply-To: <180831@nixpkgs.nixlore.dev>
References: <180831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180831/commits/38a436210bbd767db1edb2524e3fe49bf20634b1
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/libraries/lib7zip/default.nix | 45 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/libraries/lib7zip/default.nix

diff --git a/pkgs/development/libraries/lib7zip/default.nix b/pkgs/development/libraries/lib7zip/default.nix
new file mode 100644
index 000000000000..22ec0341b8d5
--- /dev/null
+++ b/pkgs/development/libraries/lib7zip/default.nix
@@ -0,0 +1,45 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+, p7zip }:
+
+stdenv.mkDerivation rec {
+  pname = "lib7zip";
+  version = "unstable-2021-05-26";
+
+  src = fetchFromGitHub {
+    owner = "stonewell";
+    repo = "lib7zip";
+    rev = "53abfeb6f1919fce3e65f21e37340153d2e4fe10";
+    sha256 = "sha256-DRnhO+YJjn0qRiPoXgpOv5ujv2knMPSyLxLFPKkziK8=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  cmakeFlags = [
+    "-DP7ZIP_SOURCE_DIR=${p7zip.src}/"
+  ];
+
+  NIX_CFLAGS_COMPILE = [
+    "-Wno-error=misleading-indentation"
+    "-Wno-error=unused-result"
+  ];
+
+  meta = with lib; {
+    inherit (src.meta) homepage;
+    description = "Small configuration file parser library for C";
+    longDescription = ''
+      libConfuse (previously libcfg) is a configuration file parser library
+      written in C. It supports sections and (lists of) values, as well as
+      some other features. It makes it very easy to add configuration file
+      capability to a program using a simple API.
+
+      The goal of libConfuse is not to be the configuration file parser library
+      with a gazillion of features. Instead, it aims to be easy to use and
+      quick to integrate with your code.
+    '';
+    license = licenses.isc;
+    platforms = platforms.linux ++ platforms.darwin;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4b9c2055deea..69570b0199a3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18487,6 +18487,8 @@ with pkgs;
 
   lib3mf = callPackage ../development/libraries/lib3mf { };
 
+  lib7zip = callPackage ../development/libraries/lib7zip { };
+
   libAfterImage = callPackage ../development/libraries/libAfterImage { };
 
   libaacs = callPackage ../development/libraries/libaacs { };
