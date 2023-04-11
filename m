From: "Lorenz Brun" <lorenz@brun.one>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] memreserver: init and add module
Date: Tue, 11 Apr 2023 22:57:25 +0000
Message-ID: <225819.patch.8c0a62e7235a@nixpkgs.nixlore.dev>
In-Reply-To: <225819@nixpkgs.nixlore.dev>
References: <225819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225819/commits/8c0a62e7235a6374f48832e152bcfd5fa8c0353b
X-GitHub-Login: lorenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds memreserver, a small utility which implements a workaround for
the inability to reliably enter deep sleep states on systems with
dedicated GPUs (i.e. those containing their own VRAM).

Linux's current PM system which is responsible for putting hardware to
sleep in an orderly fashion currently has only hierarchical
relationships and no phases, thus when the GPU is getting suspended the
kernel might have already suspended the disks. The process of suspending
a GPU with VRAM needs significant amounts of memory as all contents from
the GPU VRAM need to be moved to system RAM as GPU VRAM will be fully
powered down and thus lose its contents when entering deep sleep.
But if the disks are already suspended the kernel can no longer swap out
additional memory nor release all types of disk caches, thus even with
plenty of nominally free memory the suspend can fail due the kernel
running out of a specific allocation type. On anything but the newest
kernels (6.1+) at least on AMD this cascades into a full resume failure
which can only be fixed by a reboot.

memreserver works around this by forcing the kernel to free enough
real system memory to fit all of the GPU VRAM before allowing the system
to proceed to suspending devices. During this phase the kernel can still
flush caches and swap out data to a swap device, thus unless the system
is completely out of system memory as well as swap this will succeed.
Afterwards when the kernel suspends the GPU it now always has enough
free system memory to evacuate the entire GPU VRAM into.

It works by listing all known GPUs, checking if they have VRAM which
needs to be evacuated, summing the amount of used VRAM and then
allocating this amount as locked memory (forcing the kernel to move
everything else out of it) and immediately freeing it, thus allowing the
kernel to use it later. It currently only works for AMD GPUs, but can be
extended if we have testers for Intel dGPUs and/or nouveau.
---
 nixos/modules/hardware/memreserver.nix | 30 ++++++++++++++++++++++++
 nixos/modules/module-list.nix          |  1 +
 pkgs/misc/memreserver/default.nix      | 32 ++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix        |  2 ++
 4 files changed, 65 insertions(+)
 create mode 100644 nixos/modules/hardware/memreserver.nix
 create mode 100644 pkgs/misc/memreserver/default.nix

diff --git a/nixos/modules/hardware/memreserver.nix b/nixos/modules/hardware/memreserver.nix
new file mode 100644
index 000000000000..f7df47f149f7
--- /dev/null
+++ b/nixos/modules/hardware/memreserver.nix
@@ -0,0 +1,30 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+{
+  options = {
+    hardware.memreserver = {
+      enable = mkOption {
+        default = false;
+        type = types.bool;
+        description = lib.mdDoc ''
+          Enable memreserver sleep hook.
+          Makes sure that GPUs with dedicated VRAM can suspend correctly.
+        '';
+      };
+    };
+  };
+
+  config = mkIf hardware.memreserver.enable {
+    systemd.services.memreserver = {
+      description = "Sleep hook which frees up RAM needed to evacuate GPU VRAM into";
+      before = [ "sleep.target" ];
+      wantedBy =  [ "sleep.target" ];
+      serviceConfig = {
+        Type = "oneshot";
+        ExecStart = "${pkgs.memreserver}/bin/memreserver";
+      };
+    };
+  };
+}
+
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index abd88d285a99..8b8c23b99727 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -67,6 +67,7 @@
   ./hardware/ledger.nix
   ./hardware/logitech.nix
   ./hardware/mcelog.nix
+  ./hardware/memreserver.nix
   ./hardware/network/ath-user-regd.nix
   ./hardware/network/b43.nix
   ./hardware/network/intel-2200bg.nix
diff --git a/pkgs/misc/memreserver/default.nix b/pkgs/misc/memreserver/default.nix
new file mode 100644
index 000000000000..6a6858ad7db9
--- /dev/null
+++ b/pkgs/misc/memreserver/default.nix
@@ -0,0 +1,32 @@
+{ lib
+, stdenv
+, fetchFromGitLab
+, meson
+, ninja
+, pkg-config
+, libdrm
+}:
+
+stdenv.mkDerivation rec {
+  pname = "memreserver";
+  version = "unstable-2023-04-01";
+
+  src = fetchFromGitLab {
+    domain = "git.dolansoft.org";
+    owner = "lorenz";
+    repo = pname;
+    rev = "480253e565dab935df1d1c4e615ebc8a8dc81ba4";
+    hash = "sha256-HjcrH98hH2zKdsHolYCFugL39sT1VjroVhRf8a8dpIA=";
+  };
+
+  nativeBuildInputs = [ meson ninja pkg-config ];
+  buildInputs = [ libdrm ];
+
+  meta = with lib; {
+    homepage = "https://git.dolansoft.org/lorenz/memreserver";
+    description = "Sleep hook which frees up RAM needed to evacuate GPU VRAM into";
+    license = licenses.mit;
+    maintainers = with maintainers; [ lorenz ];
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1581b6ec63b8..d30dfbedfb83 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26808,6 +26808,8 @@ with pkgs;
 
   impl = callPackage ../development/tools/impl { };
 
+  memreserver = callPackage ../misc/memreserver { };
+
   moq = callPackage ../development/tools/moq { };
 
   quicktemplate = callPackage ../development/tools/quicktemplate { };
