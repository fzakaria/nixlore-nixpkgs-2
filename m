From: "ktrinh" <ktrinh@anduril.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uboot: add more installed tools
Date: Thu, 21 Sep 2023 04:06:04 +0000
Message-ID: <256434.patch.857511ced148@nixpkgs.nixlore.dev>
In-Reply-To: <256434@nixpkgs.nixlore.dev>
References: <256434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256434/commits/857511ced14800f488e69e25ef479e3c6bb9c9d1
X-GitHub-Login: ktrinh-anduril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/uboot/default.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
index 9ac761601270..0ae376ab2046 100644
--- a/pkgs/misc/uboot/default.nix
+++ b/pkgs/misc/uboot/default.nix
@@ -2,6 +2,8 @@
 , lib
 , bc
 , bison
+, coreutils-full
+, netcat
 , dtc
 , fetchFromGitHub
 , fetchpatch
@@ -10,6 +12,7 @@
 , gnutls
 , installShellFiles
 , libuuid
+, makeWrapper
 , meson-tools
 , ncurses
 , openssl
@@ -64,6 +67,7 @@ let
       flex
       installShellFiles
       openssl
+      makeWrapper # to wrap tools scripts
       (buildPackages.python3.withPackages (p: [
         p.libfdt
         p.setuptools # for pkg_resources
@@ -139,6 +143,9 @@ in {
 
     postInstall = ''
       installManPage doc/*.1
+
+      wrapProgram $out/bin/netconsole --prefix PATH : ${lib.makeBinPath [ coreutils-full netcat ]}
+      wrapProgram $out/bin/jtagconsole --prefix PATH : ${lib.makeBinPath [ coreutils-full netcat ]}
     '';
     filesToInstall = [
       "tools/dumpimage"
@@ -146,6 +153,11 @@ in {
       "tools/kwboot"
       "tools/mkenvimage"
       "tools/mkimage"
+      "tools/mkeficapsule"
+      "tools/fit_check_sign"
+      "tools/fdt_add_pubkey"
+      "tools/netconsole"
+      "tools/jtagconsole"
     ];
   };
 
