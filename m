From: "Lana Black" <lana@illuminati.industries>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] solo5: 0.7.5 -> 0.8.0
Date: Sat, 29 Apr 2023 08:51:49 +0000
Message-ID: <228874.patch.3887161edb08@nixpkgs.nixlore.dev>
In-Reply-To: <228874@nixpkgs.nixlore.dev>
References: <228874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228874/commits/3887161edb085fb6bf0e5ddc51d9f7cdf8a1469e
X-GitHub-Login: greydot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/solo5/0001-Fix-test.patch | 25 ----------------------
 pkgs/os-specific/solo5/default.nix         |  6 ++----
 2 files changed, 2 insertions(+), 29 deletions(-)
 delete mode 100644 pkgs/os-specific/solo5/0001-Fix-test.patch

diff --git a/pkgs/os-specific/solo5/0001-Fix-test.patch b/pkgs/os-specific/solo5/0001-Fix-test.patch
deleted file mode 100644
index bd01c129bec2..000000000000
--- a/pkgs/os-specific/solo5/0001-Fix-test.patch
+++ /dev/null
@@ -1,25 +0,0 @@
-From bf1f143455d1c8283d90964e0121b50c14a67bda Mon Sep 17 00:00:00 2001
-From: Lana Black <lana@illuminati.industries>
-Date: Sat, 11 Feb 2023 11:53:21 +0000
-Subject: [PATCH] Fix test.
-
----
- tests/tests.bats | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/tests/tests.bats b/tests/tests.bats
-index c542b7a..98520ee 100644
---- a/tests/tests.bats
-+++ b/tests/tests.bats
-@@ -196,7 +196,7 @@ xen_expect_abort() {
-   run test_hello/test_hello.hvt
-   case "${CONFIG_HOST}" in
-   Linux)
--    [ "$status" -eq 127 ] && [[ "$output" == *"No such file or directory"* ]]
-+    [ "$status" -eq 127 ] && ([[ "$output" == *"No such file or directory"* ]] || [[ "$output" == *"required file not found"* ]])
-     ;;
-   FreeBSD)
-     # XXX: imgact_elf.c:load_interp() outputs the "ELF interpreter ... not
--- 
-2.39.0
-
diff --git a/pkgs/os-specific/solo5/default.nix b/pkgs/os-specific/solo5/default.nix
index c436f247866f..f235902a91cd 100644
--- a/pkgs/os-specific/solo5/default.nix
+++ b/pkgs/os-specific/solo5/default.nix
@@ -2,7 +2,7 @@
 , pkg-config, qemu, syslinux, util-linux }:
 
 let
-  version = "0.7.5";
+  version = "0.8.0";
   # list of all theoretically available targets
   targets = [
     "genode"
@@ -21,11 +21,9 @@ in stdenv.mkDerivation {
 
   src = fetchurl {
     url = "https://github.com/Solo5/solo5/releases/download/v${version}/solo5-v${version}.tar.gz";
-    sha256 = "sha256-viwrS9lnaU8sTGuzK/+L/PlMM/xRRtgVuK5pixVeDEw=";
+    sha256 = "sha256-t80VOZ8Tr1Dq+mJfRPVLGqYprCaqegcQtDqdoHaSXW0=";
   };
 
-  patches = [ ./0001-Fix-test.patch ];
-
   hardeningEnable = [ "pie" ];
 
   configurePhase = ''
