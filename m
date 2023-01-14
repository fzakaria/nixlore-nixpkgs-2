From: "cidkidnix" <cidkidnix@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Add HP-vendor kernel module
Date: Sat, 14 Jan 2023 02:56:33 +0000
Message-ID: <210615.patch.e4b9ea54d1b3@nixpkgs.nixlore.dev>
In-Reply-To: <210615@nixpkgs.nixlore.dev>
References: <210615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210615/commits/e4b9ea54d1b3f28fb737ef6668220012293f9fb1
X-GitHub-Login: cidkidnix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Used on the HP Dev One laptops from System76 & HP
---
 pkgs/os-specific/linux/hp-vendor/default.nix | 38 ++++++++++++++++++++
 pkgs/top-level/linux-kernels.nix             |  2 ++
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/os-specific/linux/hp-vendor/default.nix

diff --git a/pkgs/os-specific/linux/hp-vendor/default.nix b/pkgs/os-specific/linux/hp-vendor/default.nix
new file mode 100644
index 000000000000..c43535fe1cbb
--- /dev/null
+++ b/pkgs/os-specific/linux/hp-vendor/default.nix
@@ -0,0 +1,38 @@
+{ lib, stdenv, fetchFromGitHub, kernel }:
+stdenv.mkDerivation rec {
+  name = "hp-vendor-${version}-${kernel.version}";
+  version = "master_jammy";
+
+  passthru.moduleName = "hp-vendor";
+
+  src = (fetchFromGitHub {
+    owner = "pop-os";
+    repo = "hp-vendor";
+    rev = "eeb8e7432224902587089593083ec018fb7edbd8";
+    sha256 = "sha256-y+naNa4jURzdh8N2uqeIgs9MGEP3J/0MG+AcTD6k2KY=";
+  }) + "/dkms";
+
+  hardeningDisable = [ "pic" ];
+
+  nativeBuildInputs = kernel.moduleBuildDependencies;
+
+  buildFlags = [
+    "KERNEL_DIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
+  ];
+
+  installPhase = ''
+    install -D hp_vendor.ko $out/lib/modules/${kernel.modDirVersion}/misc/hp_vendor.ko
+  '';
+
+  meta = with lib; {
+    maintainers = [ maintainers.cidkidnix ];
+    license = [ licenses.gpl2Plus ];
+    platforms = [ "i686-linux" "x86_64-linux" ];
+    broken = versionOlder kernel.version "4.14";
+    description = "System76 HP-Vendor DKMS driver";
+    homepage = "https://github.com/pop-os/hp-vendor";
+    longDescription = ''
+      The System76 HP vendor DKMS driver
+    '';
+  };
+}
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index a9e381adc88d..b52c125a52c9 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -453,6 +453,8 @@ in {
 
     systemtap = callPackage ../development/tools/profiling/systemtap { };
 
+    hp-vendor = callPackage ../os-specific/linux/hp-vendor { };
+
     system76 = callPackage ../os-specific/linux/system76 { };
 
     system76-acpi = callPackage ../os-specific/linux/system76-acpi { };
