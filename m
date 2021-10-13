From: "Piper McCorkle" <contact@piperswe.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/27] stdenv: add derivation for building seeds from scratch
Date: Wed, 13 Oct 2021 03:38:54 +0000
Message-ID: <141448.patch.1e4c597518c6@nixpkgs.nixlore.dev>
In-Reply-To: <141448@nixpkgs.nixlore.dev>
References: <141448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141448/commits/1e4c597518c61287a6688333f4db8d30cf55c66f
X-GitHub-Login: piperswe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/linux/make-bootstrap-tools.nix |  3 ++-
 pkgs/stdenv/linux/scratch/default.nix      |  9 +++++++++
 pkgs/stdenv/linux/scratch/stage1.nix       | 17 +++++++++++++++++
 pkgs/stdenv/linux/scratch/stage2.nix       | 19 +++++++++++++++++++
 pkgs/stdenv/linux/scratch/stage3.nix       | 19 +++++++++++++++++++
 5 files changed, 66 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/stdenv/linux/scratch/default.nix
 create mode 100644 pkgs/stdenv/linux/scratch/stage1.nix
 create mode 100644 pkgs/stdenv/linux/scratch/stage2.nix
 create mode 100644 pkgs/stdenv/linux/scratch/stage3.nix

diff --git a/pkgs/stdenv/linux/make-bootstrap-tools.nix b/pkgs/stdenv/linux/make-bootstrap-tools.nix
index cff09ea518c7..a50b8e07724f 100644
--- a/pkgs/stdenv/linux/make-bootstrap-tools.nix
+++ b/pkgs/stdenv/linux/make-bootstrap-tools.nix
@@ -1,9 +1,10 @@
 { localSystem ? { system = builtins.currentSystem; }
 , crossSystem ? null
+, nixpkgs ? import ../../..
+, pkgs ? import nixpkgs { inherit localSystem crossSystem; }
 }:
 
 let
-  pkgs = import ../../.. { inherit localSystem crossSystem; };
   libc = pkgs.stdenv.cc.libc;
 in with pkgs; rec {
 
diff --git a/pkgs/stdenv/linux/scratch/default.nix b/pkgs/stdenv/linux/scratch/default.nix
new file mode 100644
index 000000000000..835fe53d7262
--- /dev/null
+++ b/pkgs/stdenv/linux/scratch/default.nix
@@ -0,0 +1,9 @@
+# Usage: nix-build ./default.nix --argstr to powerpc64le-linux -A dist
+{ from ? builtins.currentSystem, to, nixpkgs ? import ../../../.. }:
+let
+  args = { inherit from to nixpkgs; };
+  stage1 = import ./stage1.nix args;
+  stage2 = import ./stage2.nix args stage1;
+  stage3 = import ./stage3.nix args stage2;
+in
+  stage3
diff --git a/pkgs/stdenv/linux/scratch/stage1.nix b/pkgs/stdenv/linux/scratch/stage1.nix
new file mode 100644
index 000000000000..26388533ab96
--- /dev/null
+++ b/pkgs/stdenv/linux/scratch/stage1.nix
@@ -0,0 +1,17 @@
+# Stage 1 is to cross-compile seeds.
+{ from, to, nixpkgs }:
+let
+  make-bootstrap-tools = import ../make-bootstrap-tools.nix;
+in
+  make-bootstrap-tools rec {
+    localSystem = {
+      system = from;
+    };
+    crossSystem = {
+      system = to;
+    };
+    inherit nixpkgs;
+    pkgs = nixpkgs {
+      inherit localSystem crossSystem;
+    };
+  }
diff --git a/pkgs/stdenv/linux/scratch/stage2.nix b/pkgs/stdenv/linux/scratch/stage2.nix
new file mode 100644
index 000000000000..e077cb1da025
--- /dev/null
+++ b/pkgs/stdenv/linux/scratch/stage2.nix
@@ -0,0 +1,19 @@
+# Stage 2 is to natively compile seeds using the cross-compiled seeds.
+{ from, to, nixpkgs }:
+stage1:
+let
+  make-bootstrap-tools = import ../make-bootstrap-tools.nix;
+in
+  make-bootstrap-tools rec {
+    localSystem = {
+      system = to;
+    };
+    inherit nixpkgs;
+    pkgs = nixpkgs {
+      inherit localSystem;
+      bootstrapTools = {
+        busybox = "${stage1.build}/on-server/busybox";
+        bootstrapTools = "${stage1.build}/on-server/bootstrap-tools.tar.xz";
+      };
+    };
+  }
diff --git a/pkgs/stdenv/linux/scratch/stage3.nix b/pkgs/stdenv/linux/scratch/stage3.nix
new file mode 100644
index 000000000000..e4d86093549d
--- /dev/null
+++ b/pkgs/stdenv/linux/scratch/stage3.nix
@@ -0,0 +1,19 @@
+# Stage 2 is to natively compile seeds using the native-cross hybrid seeds.
+{ from, to, nixpkgs }:
+stage2:
+let
+  make-bootstrap-tools = import ../make-bootstrap-tools.nix;
+in
+  make-bootstrap-tools rec {
+    localSystem = {
+      system = to;
+    };
+    inherit nixpkgs;
+    pkgs = nixpkgs {
+      inherit localSystem;
+      bootstrapTools = {
+        busybox = "${stage2.build}/on-server/busybox";
+        bootstrapTools = "${stage2.build}/on-server/bootstrap-tools.tar.xz";
+      };
+    };
+  }
