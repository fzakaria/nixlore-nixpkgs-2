From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages*.xmm7360-pci: unbreak for kernels > 5.14
Date: Sun, 28 Nov 2021 13:10:57 +0000
Message-ID: <147709.patch.c8faef5d8144@nixpkgs.nixlore.dev>
In-Reply-To: <147709@nixpkgs.nixlore.dev>
References: <147709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147709/commits/c8faef5d81440573470dc8e298216e0700a67932
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As of v5.15, the `put_tty_driver` alias has been dropped in favor of
directly calling `tty_driver_kref_put` (9f90a4ddef4e). Apply this change
in the xmm7360 driver in order to allow building on recent kernels.

See https://github.com/xmm7360/xmm7360-pci/pull/152
---
 pkgs/os-specific/linux/xmm7360-pci/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/xmm7360-pci/default.nix b/pkgs/os-specific/linux/xmm7360-pci/default.nix
index 6a589ff889c3..1b6bf3bd8c3c 100644
--- a/pkgs/os-specific/linux/xmm7360-pci/default.nix
+++ b/pkgs/os-specific/linux/xmm7360-pci/default.nix
@@ -11,6 +11,11 @@ stdenv.mkDerivation rec {
     sha256 = "1wdb0phqg9rj9g9ycqdya0m7lx24kzjlh25yw0ifp898ddxrrr0c";
   };
 
+  patches = fetchpatch {
+    url = "https://github.com/xmm7360/xmm7360-pci/commit/72e2d597d19d7b2a4e172637715aa0c14deaee71.patch";
+    sha256 = "sha256-8vS9dApk3MdHsFs+dUOhy0VxfL/aOGHyLYaQQVX7Q+A=";
+  };
+
   makeFlags = [ "KDIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build" ];
 
   nativeBuildInputs = kernel.moduleBuildDependencies;
@@ -24,6 +29,6 @@ stdenv.mkDerivation rec {
     license = licenses.isc;
     maintainers = with maintainers; [ flokli hexa ];
     platforms = platforms.linux;
-    broken = kernel.kernelOlder "4.10" || kernel.kernelAtLeast "5.14";
+    broken = kernel.kernelOlder "4.10";
   };
 }
