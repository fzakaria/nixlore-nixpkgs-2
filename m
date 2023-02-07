From: "Jake Waksbaum" <jake.waksbaum@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/14] Remove arch-specific environment variables
Date: Tue, 07 Feb 2023 17:08:21 +0000
Message-ID: <215158.patch.bbd12b15c89a@nixpkgs.nixlore.dev>
In-Reply-To: <215158@nixpkgs.nixlore.dev>
References: <215158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215158/commits/bbd12b15c89aca1050f2e271f2157382874e5a1f
X-GitHub-Login: jbaum98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/opensmalltalk-vm/default.nix            | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/compilers/opensmalltalk-vm/default.nix b/pkgs/development/compilers/opensmalltalk-vm/default.nix
index 8e7e7bad8b7e..fc1d872916ca 100644
--- a/pkgs/development/compilers/opensmalltalk-vm/default.nix
+++ b/pkgs/development/compilers/opensmalltalk-vm/default.nix
@@ -119,7 +119,7 @@ let
         vmName = "squeak.cog.spur";
         scriptName = "squeak";
         configureFlagsArray = ''(
-          CFLAGS="-march=armv8-a -mtune=cortex-a72 -g -O2 -DNDEBUG -DDEBUGVM=0 -DMUSL -D_GNU_SOURCE -DUSEEVDEV -DCOGMTVM=0 -DDUAL_MAPPED_CODE_ZONE=1"
+          CFLAGS="-DNDEBUG -DDEBUGVM=0 -DMUSL -D_GNU_SOURCE -DUSEEVDEV -DCOGMTVM=0 -DDUAL_MAPPED_CODE_ZONE=1"
           LIBS="-lrt"
         )'';
         configureFlags = [
@@ -135,8 +135,7 @@ let
         vmName = "squeak.stack.spur";
         scriptName = "squeak";
         configureFlagsArray = ''(
-          CFLAGS="-g -O2 -DNDEBUG -DDEBUGVM=0 -DMUSL -D_GNU_SOURCE -DUSEEVDEV -D__ARM_ARCH_ISA_A64 -DARM64 -D__arm__ -D__arm64__ -D__aarch64__"
-          TARGET_ARCH="-march=armv8-a"
+          CFLAGS="-DNDEBUG -DDEBUGVM=0 -DMUSL -D_GNU_SOURCE -DUSEEVDEV -D__ARM_ARCH_ISA_A64 -DARM64 -D__arm__ -D__arm64__ -D__aarch64__"
         )'';
         configureFlags = [
           "--with-vmversion=5.0"
@@ -153,8 +152,7 @@ let
         vmName = "newspeak.cog.spur";
         scriptName = "newspeak";
         configureFlagsArray = ''(
-          CFLAGS="-g -O2 -DNDEBUG -DDEBUGVM=0 -msse2"
-          TARGET_ARCH="-m64"
+          CFLAGS="-DNDEBUG -DDEBUGVM=0 -msse2"
         )'';
         configureFlags = [
           "--with-vmversion=5.0"
@@ -169,8 +167,7 @@ let
         vmName = "squeak.cog.spur";
         scriptName = "squeak";
         configureFlagsArray = ''(
-          CFLAGS="-g -O2 -DNDEBUG -DDEBUGVM=0 -msse2 -DCOGMTVM=0"
-          TARGET_ARCH="-m64"
+          CFLAGS="-DNDEBUG -DDEBUGVM=0 -msse2 -DCOGMTVM=0"
         )'';
         configureFlags = [
           "--with-vmversion=5.0"
