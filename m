From: "Jake Waksbaum" <jake.waksbaum@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/14] add x86-64 vms
Date: Tue, 07 Feb 2023 17:08:11 +0000
Message-ID: <215158.patch.24343bb48dc5@nixpkgs.nixlore.dev>
In-Reply-To: <215158@nixpkgs.nixlore.dev>
References: <215158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215158/commits/24343bb48dc534b17bb2405d8a5a0f74fd4c2bc2
X-GitHub-Login: jbaum98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/opensmalltalk-vm/default.nix    |  5 ++--
 .../compilers/opensmalltalk-vm/vms.nix        | 26 +++++++++++++++++++
 2 files changed, 29 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/opensmalltalk-vm/default.nix b/pkgs/development/compilers/opensmalltalk-vm/default.nix
index 624e5d6d90e8..77e42bf4bc52 100644
--- a/pkgs/development/compilers/opensmalltalk-vm/default.nix
+++ b/pkgs/development/compilers/opensmalltalk-vm/default.nix
@@ -12,9 +12,10 @@ let
         vms)
     vmData;
 in
-if stdenv.targetPlatform.system == "aarch64-linux"
-then vmDerivs."linux64ARMv8"
+if stdenv.targetPlatform.system == "aarch64-linux" then vmDerivs."linux64ARMv8"
+else if stdenv.targetPlatform.system == "x86_64-linux" then vmDerivs."linux64x64"
 else
   throw "Unsupported platform: only the following platforms are supported.
     - aarch64-linux
+    - x86_64-linux
   "
diff --git a/pkgs/development/compilers/opensmalltalk-vm/vms.nix b/pkgs/development/compilers/opensmalltalk-vm/vms.nix
index 1423c68f3264..0da621c9d549 100644
--- a/pkgs/development/compilers/opensmalltalk-vm/vms.nix
+++ b/pkgs/development/compilers/opensmalltalk-vm/vms.nix
@@ -27,4 +27,30 @@
       ];
     };
   };
+  "linux64x64" = {
+    "newspeak.cog.spur" = {
+      configureFlagsArray = ''(
+        CFLAGS="-g -O2 -DNDEBUG -DDEBUGVM=0 -msse2"
+        TARGET_ARCH="-m64"
+      )'';
+      configureFlags = [
+        "--with-vmversion=5.0"
+        "--with-src=src/spur64.cog.newspeak"
+        "--without-vm-display-fbdev"
+        "--without-npsqueak"
+      ];
+    };
+    "squeak.cog.spur" = {
+      configureFlagsArray = ''(
+        CFLAGS="-g -O2 -DNDEBUG -DDEBUGVM=0 -msse2 -DCOGMTVM=0"
+        TARGET_ARCH="-m64"
+      )'';
+      configureFlags = [
+        "--with-vmversion=5.0"
+        "--with-src=src/spur64.cog"
+        "--with-scriptname=spur64"
+        "--without-npsqueak"
+      ];
+    };
+  };
 }
