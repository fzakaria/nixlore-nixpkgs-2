From: "Patrick Hilhorst" <git@hilhorst.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] nixos/tests/vscodium-wayland: init
Date: Wed, 19 May 2021 12:35:20 +0000
Message-ID: <123680.patch.6ecb9a352f04@nixpkgs.nixlore.dev>
In-Reply-To: <123680@nixpkgs.nixlore.dev>
References: <123680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123680/commits/6ecb9a352f046013b8d81053678017705a150559
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/common/wayland-cage.nix | 14 ++++++++
 nixos/tests/vscodium-wayland.nix    | 54 +++++++++++++++++++++++++++++
 2 files changed, 68 insertions(+)
 create mode 100644 nixos/tests/common/wayland-cage.nix
 create mode 100644 nixos/tests/vscodium-wayland.nix

diff --git a/nixos/tests/common/wayland-cage.nix b/nixos/tests/common/wayland-cage.nix
new file mode 100644
index 000000000000..55aeb858d7a4
--- /dev/null
+++ b/nixos/tests/common/wayland-cage.nix
@@ -0,0 +1,14 @@
+{ ... }:
+
+{
+  imports = [ ./user-account.nix ];
+  services.cage = {
+    enable = true;
+    user = "alice";
+  };
+
+  virtualisation = {
+    memorySize = 1024;
+    qemu.options = [ "-vga virtio" ];
+  };
+}
diff --git a/nixos/tests/vscodium-wayland.nix b/nixos/tests/vscodium-wayland.nix
new file mode 100644
index 000000000000..1321c8b98274
--- /dev/null
+++ b/nixos/tests/vscodium-wayland.nix
@@ -0,0 +1,54 @@
+import ./make-test-python.nix ({ pkgs, ...} :
+
+{
+  name = "vscodium-wayland";
+  meta = with pkgs.lib.maintainers; {
+    maintainers = [ synthetica ];
+  };
+
+  machine = { ... }:
+
+  {
+    imports = [
+      ./common/wayland-cage.nix
+    ];
+
+    services.cage.program = ''
+      ${pkgs.vscodium}/bin/codium \
+        --enable-features=UseOzonePlatform \
+        --ozone-platform=wayland
+      '';
+
+    fonts.fonts = with pkgs; [
+      dejavu_fonts
+    ];
+  };
+
+  enableOCR = true;
+
+  testScript = { nodes, ... }: ''
+    start_all()
+    machine.wait_for_unit('graphical.target')
+    machine.wait_until_succeeds('pgrep -x codium')
+
+    machine.wait_for_text('VSCodium')
+    machine.screenshot('start_screen')
+
+    test_string = 'testfile'
+
+    machine.send_key('ctrl-n')
+    machine.wait_for_text('Untitled')
+    machine.screenshot('empty_editor')
+
+    machine.send_chars(test_string)
+    machine.wait_for_text(test_string)
+    machine.screenshot('editor')
+
+    machine.send_key('ctrl-s')
+    machine.wait_for_text('Save')
+    machine.screenshot('save_window')
+
+    machine.send_key('ret')
+    machine.wait_for_file(f'/home/alice/{test_string}')
+  '';
+})
