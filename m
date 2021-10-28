From: "Patrick Hilhorst" <git@hilhorst.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixosTests.cage: refactor out common parts
Date: Thu, 28 Oct 2021 11:33:28 +0000
Message-ID: <143359.patch.d7cfcc5e8662@nixpkgs.nixlore.dev>
In-Reply-To: <143359@nixpkgs.nixlore.dev>
References: <143359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143359/commits/d7cfcc5e8662d0d503417c555b19dcc6a38cf33a
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/cage.nix                | 14 +++-----------
 nixos/tests/common/wayland-cage.nix | 11 +++++++++++
 2 files changed, 14 insertions(+), 11 deletions(-)
 create mode 100644 nixos/tests/common/wayland-cage.nix

diff --git a/nixos/tests/cage.nix b/nixos/tests/cage.nix
index e6bef374d303..f919f3092b54 100644
--- a/nixos/tests/cage.nix
+++ b/nixos/tests/cage.nix
@@ -9,17 +9,9 @@ import ./make-test-python.nix ({ pkgs, ...} :
   machine = { ... }:
 
   {
-    imports = [ ./common/user-account.nix ];
-    services.cage = {
-      enable = true;
-      user = "alice";
-      # Disable color and bold and use a larger font to make OCR easier:
-      program = "${pkgs.xterm}/bin/xterm -cm -pc -fa Monospace -fs 24";
-    };
-
-    virtualisation.memorySize = 1024;
-    # Need to switch to a different GPU driver than the default one (-vga std) so that Cage can launch:
-    virtualisation.qemu.options = [ "-vga none -device virtio-gpu-pci" ];
+    imports = [ ./common/wayland-cage.nix ];
+    # Disable color and bold and use a larger font to make OCR easier:
+    services.cage.program = "${pkgs.xterm}/bin/xterm -cm -pc -fa Monospace -fs 24";
   };
 
   enableOCR = true;
diff --git a/nixos/tests/common/wayland-cage.nix b/nixos/tests/common/wayland-cage.nix
new file mode 100644
index 000000000000..dc4aba599cf3
--- /dev/null
+++ b/nixos/tests/common/wayland-cage.nix
@@ -0,0 +1,11 @@
+{ pkgs, ... }: {
+  imports = [ ./user-account.nix ];
+  services.cage = {
+    enable = true;
+    user = "alice";
+  };
+
+  virtualisation.memorySize = 1024;
+  # Need to switch to a different GPU driver than the default one (-vga std) so that Cage can launch:
+  virtualisation.qemu.options = [ "-vga none -device virtio-gpu-pci" ];
+}
