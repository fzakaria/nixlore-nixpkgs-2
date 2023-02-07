From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] cryptodev: remove
Date: Tue, 07 Feb 2023 22:31:00 +0000
Message-ID: <215193.patch.4b7cf98a08ac@nixpkgs.nixlore.dev>
In-Reply-To: <215193@nixpkgs.nixlore.dev>
References: <215193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215193/commits/4b7cf98a08ac070ce37ee90282b8ff42c452a60f
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cryptodev requires kernel version 4.9 which is deprecated, and is unmaintained by upstream.
Upstream: https://github.com/cryptodev-linux/cryptodev-linux
---
 pkgs/os-specific/linux/cryptodev/default.nix | 30 --------------------
 pkgs/top-level/aliases.nix                   |  1 +
 pkgs/top-level/all-packages.nix              |  2 --
 pkgs/top-level/linux-kernels.nix             |  2 --
 4 files changed, 1 insertion(+), 34 deletions(-)
 delete mode 100644 pkgs/os-specific/linux/cryptodev/default.nix

diff --git a/pkgs/os-specific/linux/cryptodev/default.nix b/pkgs/os-specific/linux/cryptodev/default.nix
deleted file mode 100644
index 2fe98f8b801d..000000000000
--- a/pkgs/os-specific/linux/cryptodev/default.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{ fetchFromGitHub, lib, stdenv, kernel ? false }:
-
-stdenv.mkDerivation rec {
-  pname = "cryptodev-linux-1.12";
-  name = "${pname}-${kernel.version}";
-
-  src = fetchFromGitHub {
-    owner = "cryptodev-linux";
-    repo = "cryptodev-linux";
-    rev = pname;
-    sha256 = "sha256-vJQ10rG5FGbeEOqCUmH/pZ0P77kAW/MtUarywbtIyHw=";
-  };
-
-  nativeBuildInputs = kernel.moduleBuildDependencies;
-  hardeningDisable = [ "pic" ];
-
-  makeFlags = kernel.makeFlags ++ [
-    "KERNEL_DIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
-    "INSTALL_MOD_PATH=$(out)"
-    "prefix=$(out)"
-  ];
-
-  meta = {
-    description = "Device that allows access to Linux kernel cryptographic drivers";
-    homepage = "http://cryptodev-linux.org/";
-    maintainers = with lib.maintainers; [ fortuneteller2k ];
-    license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 818abd1e3672..aa215ae7855f 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -249,6 +249,7 @@ mapAliases ({
   cpp_ethereum = throw "cpp_ethereum has been removed; abandoned upstream"; # Added 2020-11-30
   cpuminer-multi = throw "cpuminer-multi has been removed: deleted by upstream"; # Added 2022-01-07
   crafty = throw "crafty has been removed: deleted by upstream"; # Added 2022-01-07
+  cryptodev = throw "cryptodev has been removed because it is abandoned by upstream"; # Added 2022-02-07
   cryptol = throw "cryptol was removed due to prolonged broken build"; # Added 2020-08-21
   cryptpad = throw "cryptpad has been removed, because it was unmaintained in nixpkgs"; # Added 2022-07-04
   ctl = throw "ctl has been removed: abandoned by upstream"; # Added 2022-05-13
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 94664aeec739..e182dab1bf55 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26053,8 +26053,6 @@ with pkgs;
 
   linux-doc = callPackage ../os-specific/linux/kernel/htmldocs.nix { };
 
-  cryptodev = linuxKernel.packages.linux_4_9.cryptodev;
-
   dpdk = callPackage ../os-specific/linux/dpdk {
     kernel = null; # dpdk modules are in linuxPackages.dpdk.kmod
   };
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index 56225b6d4241..eba03f0aae85 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -301,8 +301,6 @@ in {
       withDriver = true;
     };
 
-    cryptodev = callPackage ../os-specific/linux/cryptodev { };
-
     cpupower = callPackage ../os-specific/linux/cpupower { };
 
     ddcci-driver = callPackage ../os-specific/linux/ddcci { };
