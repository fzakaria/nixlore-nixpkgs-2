From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] talosctl: provide path to UEFI firmware
Date: Fri, 08 Apr 2022 08:21:08 +0000
Message-ID: <167836.patch.b3e36ad50e68@nixpkgs.nixlore.dev>
In-Reply-To: <167836@nixpkgs.nixlore.dev>
References: <167836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167836/commits/b3e36ad50e68edfe34e5a8e982e5620eafb6e656
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By default, a `talosctl cluster create` will spin up VMs with UEFI.
For this to work, an UEFI firmware binary needs to be passed to qemu.
`talosctl` looks for these in various places in `/usr/share`.

On NixOS, these paths don't exist. While it's possible to pass
additional search paths (via the `--extra-uefi-search-paths` cmdline
arg), it's much more convenient to automatically have a Nix-built OVMF
firmware in the search paths.

Right now, we only do this for the "native" OVMF binaries - so if you
run an x86_64-linux talosctl binary, you can spin up a x86_64 VM out of
the box, but you won't be able to start a aarch64-linux VM without
explicitly setting `--extra-uefi-search-paths` to a aarch64 firmware
path - this is mostly due to the OVMF package not properly
crosscompiling.

We only add to the default search paths, not replace them, so people
running talosctl on non-NixOS have more search paths available.
---
 ...mu-provisioner-hardcode-path-to-OVMF.patch | 55 +++++++++++++++++++
 .../networking/cluster/talosctl/default.nix   |  9 ++-
 2 files changed, 63 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/applications/networking/cluster/talosctl/0001-qemu-provisioner-hardcode-path-to-OVMF.patch

diff --git a/pkgs/applications/networking/cluster/talosctl/0001-qemu-provisioner-hardcode-path-to-OVMF.patch b/pkgs/applications/networking/cluster/talosctl/0001-qemu-provisioner-hardcode-path-to-OVMF.patch
new file mode 100644
index 000000000000..0f7b5db6d502
--- /dev/null
+++ b/pkgs/applications/networking/cluster/talosctl/0001-qemu-provisioner-hardcode-path-to-OVMF.patch
@@ -0,0 +1,55 @@
+From 0329d29be24c17eb668b7178e391015eb4ad34ac Mon Sep 17 00:00:00 2001
+From: Florian Klink <flokli@flokli.de>
+Date: Fri, 8 Apr 2022 08:09:46 +0200
+Subject: [PATCH] qemu provisioner: hardcode path to OVMF
+
+The qemu provisioner needs UEFI firmware, which doesn't live in
+/usr/share/ovmf or /usr/share/qemu-efi-aarch64 on NixOS.
+
+Avoid having to specify `--extra-uefi-search-paths` on every
+`talosctl cluster create` invocation, by also adding a nix-provided path
+to the list of search paths.
+
+Keep the existing search paths intact, so people running a nix-built
+talosctl on non-NixOS can still pick up UEFI firmware that's not
+(yet) provided by Nix - such as the aarch64 OVMF firmware for the
+x86_64-linux talosctl binary.
+---
+ pkg/provision/providers/qemu/arch.go | 14 ++++++++++++--
+ 1 file changed, 12 insertions(+), 2 deletions(-)
+
+diff --git a/pkg/provision/providers/qemu/arch.go b/pkg/provision/providers/qemu/arch.go
+index 49a298a1..3c1c27c9 100644
+--- a/pkg/provision/providers/qemu/arch.go
++++ b/pkg/provision/providers/qemu/arch.go
+@@ -74,7 +74,12 @@ type PFlash struct {
+ func (arch Arch) PFlash(uefiEnabled bool, extraUEFISearchPaths []string) []PFlash {
+ 	switch arch {
+ 	case ArchArm64:
+-		uefiSourcePaths := []string{"/usr/share/qemu-efi-aarch64/QEMU_EFI.fd", "/usr/share/OVMF/QEMU_EFI.fd"}
++		uefiSourcePaths := []string{
++			"@ovmf@/QEMU_EFI.fd",
++			"/usr/share/qemu-efi-aarch64/QEMU_EFI.fd",
++			"/usr/share/OVMF/QEMU_EFI.fd",
++		}
++
+ 		for _, p := range extraUEFISearchPaths {
+ 			uefiSourcePaths = append(uefiSourcePaths, filepath.Join(p, "QEMU_EFI.fd"))
+ 		}
+@@ -93,7 +98,12 @@ func (arch Arch) PFlash(uefiEnabled bool, extraUEFISearchPaths []string) []PFlas
+ 			return nil
+ 		}
+ 
+-		uefiSourcePaths := []string{"/usr/share/ovmf/OVMF.fd", "/usr/share/OVMF/OVMF.fd"}
++		uefiSourcePaths := []string{
++			"@ovmf@/OVMF.fd",
++			"/usr/share/ovmf/OVMF.fd",
++			"/usr/share/OVMF/OVMF.fd",
++		}
++
+ 		for _, p := range extraUEFISearchPaths {
+ 			uefiSourcePaths = append(uefiSourcePaths, filepath.Join(p, "OVMF.fd"))
+ 		}
+-- 
+2.35.1
+
diff --git a/pkgs/applications/networking/cluster/talosctl/default.nix b/pkgs/applications/networking/cluster/talosctl/default.nix
index 7e12f18a78c5..b2f7ab786cc8 100644
--- a/pkgs/applications/networking/cluster/talosctl/default.nix
+++ b/pkgs/applications/networking/cluster/talosctl/default.nix
@@ -1,4 +1,4 @@
-{ lib, buildGoModule, fetchFromGitHub, installShellFiles }:
+{ lib, buildGoModule, fetchFromGitHub, installShellFiles, OVMF, substituteAll }:
 let
   # look for GO_LDFLAGS getting set in the Makefile
   version = "1.0.1";
@@ -19,6 +19,13 @@ buildGoModule rec {
     inherit sha256;
   };
 
+  patches = [
+    (substituteAll {
+      src = ./0001-qemu-provisioner-hardcode-path-to-OVMF.patch;
+      ovmf = "${OVMF.fd}/FV";
+    })
+  ];
+
   ldflags =
     let
       versionPkg = "github.com/talos-systems/talos/pkg/version"; # VERSION_PKG
