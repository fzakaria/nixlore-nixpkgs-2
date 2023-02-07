From: "Jake Waksbaum" <jake.waksbaum@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/14] Use attrset instead of if-else
Date: Tue, 07 Feb 2023 17:08:20 +0000
Message-ID: <215158.patch.fd42228c7b67@nixpkgs.nixlore.dev>
In-Reply-To: <215158@nixpkgs.nixlore.dev>
References: <215158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215158/commits/fd42228c7b676a0c8fcca6ece3a0e5d5a1f28f84
X-GitHub-Login: jbaum98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/opensmalltalk-vm/default.nix    | 136 +++++++++---------
 1 file changed, 70 insertions(+), 66 deletions(-)

diff --git a/pkgs/development/compilers/opensmalltalk-vm/default.nix b/pkgs/development/compilers/opensmalltalk-vm/default.nix
index 98cd7c6b6214..8e7e7bad8b7e 100644
--- a/pkgs/development/compilers/opensmalltalk-vm/default.nix
+++ b/pkgs/development/compilers/opensmalltalk-vm/default.nix
@@ -112,72 +112,76 @@ let
       };
     };
 
-in
-if stdenv.targetPlatform.system == "aarch64-linux" then
-  {
-    "squeak-cog-spur" = buildVM rec {
-      platformDir = "linux64ARMv8";
-      vmName = "squeak.cog.spur";
-      scriptName = "squeak";
-      configureFlagsArray = ''(
-        CFLAGS="-march=armv8-a -mtune=cortex-a72 -g -O2 -DNDEBUG -DDEBUGVM=0 -DMUSL -D_GNU_SOURCE -DUSEEVDEV -DCOGMTVM=0 -DDUAL_MAPPED_CODE_ZONE=1"
-        LIBS="-lrt"
-      )'';
-      configureFlags = [
-        "--with-vmversion=5.0"
-        "--with-src=src/spur64.cog"
-        "--without-npsqueak"
-        "--enable-fast-bitblt"
-      ];
+  vmsByPlatform = {
+    "aarch64-linux" = {
+      "squeak-cog-spur" = buildVM {
+        platformDir = "linux64ARMv8";
+        vmName = "squeak.cog.spur";
+        scriptName = "squeak";
+        configureFlagsArray = ''(
+          CFLAGS="-march=armv8-a -mtune=cortex-a72 -g -O2 -DNDEBUG -DDEBUGVM=0 -DMUSL -D_GNU_SOURCE -DUSEEVDEV -DCOGMTVM=0 -DDUAL_MAPPED_CODE_ZONE=1"
+          LIBS="-lrt"
+        )'';
+        configureFlags = [
+          "--with-vmversion=5.0"
+          "--with-src=src/spur64.cog"
+          "--without-npsqueak"
+          "--enable-fast-bitblt"
+        ];
+      };
+
+      "squeak-stack-spur" = buildVM {
+        platformDir = "linux64ARMv8";
+        vmName = "squeak.stack.spur";
+        scriptName = "squeak";
+        configureFlagsArray = ''(
+          CFLAGS="-g -O2 -DNDEBUG -DDEBUGVM=0 -DMUSL -D_GNU_SOURCE -DUSEEVDEV -D__ARM_ARCH_ISA_A64 -DARM64 -D__arm__ -D__arm64__ -D__aarch64__"
+          TARGET_ARCH="-march=armv8-a"
+        )'';
+        configureFlags = [
+          "--with-vmversion=5.0"
+          "--with-src=src/spur64.stack"
+          "--disable-cogit"
+          "--without-npsqueak"
+        ];
+      };
     };
-    "squeak-stack-spur" = buildVM {
-      platformDir = "linux64ARMv8";
-      vmName = "squeak.stack.spur";
-      scriptName = "squeak";
-      configureFlagsArray = ''(
-        CFLAGS="-g -O2 -DNDEBUG -DDEBUGVM=0 -DMUSL -D_GNU_SOURCE -DUSEEVDEV -D__ARM_ARCH_ISA_A64 -DARM64 -D__arm__ -D__arm64__ -D__aarch64__"
-        TARGET_ARCH="-march=armv8-a"
-      )'';
-      configureFlags = [
-        "--with-vmversion=5.0"
-        "--with-src=src/spur64.stack"
-        "--disable-cogit"
-        "--without-npsqueak"
-      ];
+
+    "x86_64-linux" = {
+      "newspeak-cog-spur" = buildVM {
+        platformDir = "linux64x64";
+        vmName = "newspeak.cog.spur";
+        scriptName = "newspeak";
+        configureFlagsArray = ''(
+          CFLAGS="-g -O2 -DNDEBUG -DDEBUGVM=0 -msse2"
+          TARGET_ARCH="-m64"
+        )'';
+        configureFlags = [
+          "--with-vmversion=5.0"
+          "--with-src=src/spur64.cog.newspeak"
+          "--without-vm-display-fbdev"
+          "--without-npsqueak"
+        ];
+      };
+
+      "squeak.cog.spur" = buildVM {
+        platformDir = "linux64x64";
+        vmName = "squeak.cog.spur";
+        scriptName = "squeak";
+        configureFlagsArray = ''(
+          CFLAGS="-g -O2 -DNDEBUG -DDEBUGVM=0 -msse2 -DCOGMTVM=0"
+          TARGET_ARCH="-m64"
+        )'';
+        configureFlags = [
+          "--with-vmversion=5.0"
+          "--with-src=src/spur64.cog"
+          "--without-npsqueak"
+        ];
+      };
     };
-  }
-else if stdenv.targetPlatform.system == "x86_64-linux" then {
-  "newspeak-cog-spur" = buildVM {
-    platformDir = "linux64x64";
-    vmName = "newspeak.cog.spur";
-    scriptName = "newspeak";
-    configureFlagsArray = ''(
-        CFLAGS="-g -O2 -DNDEBUG -DDEBUGVM=0 -msse2"
-        TARGET_ARCH="-m64"
-      )'';
-    configureFlags = [
-      "--with-vmversion=5.0"
-      "--with-src=src/spur64.cog.newspeak"
-      "--without-vm-display-fbdev"
-      "--without-npsqueak"
-    ];
   };
-  "squeak.cog.spur" = buildVM {
-    platformDir = "linux64x64";
-    vmName = "squeak.cog.spur";
-    scriptName = "squeak";
-    configureFlagsArray = ''(
-        CFLAGS="-g -O2 -DNDEBUG -DDEBUGVM=0 -msse2 -DCOGMTVM=0"
-        TARGET_ARCH="-m64"
-      )'';
-    configureFlags = [
-      "--with-vmversion=5.0"
-      "--with-src=src/spur64.cog"
-      "--without-npsqueak"
-    ];
-  };
-} else
-  throw "Unsupported platform: only the following platforms are supported.
-    - aarch64-linux
-    - x86_64-linux
-  "
+
+  platform = stdenv.targetPlatform.system;
+in
+  vmsByPlatform.${platform} or
+    (throw "Unsupported platform ${platform}: only the following platforms are supported: ${builtins.attrNames vmsByPlatform}")
