From: "0poss" <brnnrlxndr@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Added DynamoRIO DBI system
Date: Fri, 17 Feb 2023 11:39:10 +0000
Message-ID: <216783.patch.604106154ae9@nixpkgs.nixlore.dev>
In-Reply-To: <216783@nixpkgs.nixlore.dev>
References: <216783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216783/commits/604106154ae9b98388528890dd9d285326c9e7df
X-GitHub-Login: 0poss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/dynamorio/default.nix | 30 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/tools/security/dynamorio/default.nix

diff --git a/pkgs/tools/security/dynamorio/default.nix b/pkgs/tools/security/dynamorio/default.nix
new file mode 100644
index 000000000000..63db9d10ffd2
--- /dev/null
+++ b/pkgs/tools/security/dynamorio/default.nix
@@ -0,0 +1,30 @@
+{ lib
+, pkgs
+, stdenv
+, fetchFromGitHub
+, perl
+, cmake }:
+
+stdenv.mkDerivation rec {
+  pname = "dynamorio";
+  version = "9.90.19402";
+
+  src = fetchFromGitHub {
+    owner = "DynamoRIO";
+    repo = "dynamorio";
+    rev = "cronbuild-${version}";
+    sha256 = "sha256-f+M8RaTZwM5/SmYc1H4wEjX1KrdNerqN8LUWlJgLe+E=";
+  };
+
+  nativeBuildInputs = [ cmake perl ];
+  buildInputs = [ ];
+  enableParallelBuilding = true;
+
+  outputs = [ "out" ];
+
+  meta = with lib; {
+    description = "Dynamic Instrumentation Tool Platform";
+    homepage = "https://dynamorio.org/";
+    maintainers = with maintainers; [ oposs ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5fdba1412cfb..64f040f6cd7e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -36246,6 +36246,8 @@ with pkgs;
 
   libtriton = callPackage ../development/libraries/libtriton { };
 
+  dynamorio = callPackage ../tools/security/dynamorio { };
+
   root = callPackage ../applications/science/misc/root {
     python = python3;
     inherit (darwin.apple_sdk.frameworks) Cocoa CoreSymbolication OpenGL;
