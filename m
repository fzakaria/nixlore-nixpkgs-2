From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clipmon: init at unstable-2022-08-28
Date: Sun, 16 Apr 2023 10:33:00 +0000
Message-ID: <226444.patch.123bbf8af243@nixpkgs.nixlore.dev>
In-Reply-To: <226444@nixpkgs.nixlore.dev>
References: <226444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226444/commits/123bbf8af2435a6486ae1da74fcd53f155d19182
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Under Wayland, an application itself is responsible for "serving" the
current clipboard contents. As soon as that happens, `clipmon` claims
the clipboard and copies the contents from the application[1].

As a result, clipboard contents are still available after closing the
application where something was copied from.

Additionally, I implemented a small VM test to check the behavior when
using Sway like this:

* Open a terminal and write something to the clipboard using `wl-copy -f`.
  That way the clipboard is held by a sub-process of the terminal (which
  simulates a Ctrl-Shift-C in `foot`, not using `-f` would cause
  `wl-copy` to fork itself to keep the contents after closing the
  terminal which wouldn't happen when copying by e.g. mouse).
* Ensure in a second terminal that the clipboard contents can be
  accessed.
* Close both terminals. Without `clipmon`, the selection would be lost
  now.
* Open another terminal and run `wl-paste` to ensure that the selection
  still exists (because of `clipmon`).

[1] https://git.sr.ht/~whynothugo/clipmon#design
---
 nixos/modules/module-list.nix              |  1 +
 nixos/modules/services/wayland/clipmon.nix | 27 +++++++++
 nixos/tests/all-tests.nix                  |  1 +
 nixos/tests/clipmon.nix                    | 66 ++++++++++++++++++++++
 pkgs/tools/wayland/clipmon/default.nix     | 32 +++++++++++
 pkgs/top-level/all-packages.nix            |  2 +
 6 files changed, 129 insertions(+)
 create mode 100644 nixos/modules/services/wayland/clipmon.nix
 create mode 100644 nixos/tests/clipmon.nix
 create mode 100644 pkgs/tools/wayland/clipmon/default.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index e0e50295abb0..30f6885d4fc4 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1135,6 +1135,7 @@
   ./services/video/unifi-video.nix
   ./services/video/v4l2-relayd.nix
   ./services/wayland/cage.nix
+  ./services/wayland/clipmon.nix
   ./services/web-apps/akkoma.nix
   ./services/web-apps/alps.nix
   ./services/web-apps/atlassian/confluence.nix
diff --git a/nixos/modules/services/wayland/clipmon.nix b/nixos/modules/services/wayland/clipmon.nix
new file mode 100644
index 000000000000..a76edcb310df
--- /dev/null
+++ b/nixos/modules/services/wayland/clipmon.nix
@@ -0,0 +1,27 @@
+{ lib, pkgs, config, ... }:
+
+with lib;
+
+let
+  cfg = config.services.clipmon;
+in {
+  options.services.clipmon = {
+    enable = mkEnableOption (mdDoc "clipmon");
+  };
+
+  config = mkIf cfg.enable {
+    systemd.user.services.clipmon = {
+      description = "Clipboard monitor for Wayland";
+      documentation = [ "https://sr.ht/~whynothugo/clipmon" ];
+      after = [ "graphical-session.target" ];
+      partOf = [ "graphical-session.target" ];
+      wantedBy = [ "graphical-session.target" ];
+      serviceConfig = {
+        Restart = "on-failure";
+        ExecStart = "${pkgs.clipmon}/bin/clipmon";
+      };
+    };
+  };
+
+  meta.maintainers = with maintainers; [ ma27 ];
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 201dc3d72b50..24d15f37d03a 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -135,6 +135,7 @@ in {
   cinnamon = handleTest ./cinnamon.nix {};
   cjdns = handleTest ./cjdns.nix {};
   clickhouse = handleTest ./clickhouse.nix {};
+  clipmon = handleTest ./clipmon.nix {};
   cloud-init = handleTest ./cloud-init.nix {};
   cloud-init-hostname = handleTest ./cloud-init-hostname.nix {};
   cloudlog = handleTest ./cloudlog.nix {};
diff --git a/nixos/tests/clipmon.nix b/nixos/tests/clipmon.nix
new file mode 100644
index 000000000000..85d8ecb3b9fc
--- /dev/null
+++ b/nixos/tests/clipmon.nix
@@ -0,0 +1,66 @@
+import ./make-test-python.nix ({ lib, ... }: {
+  name = "clipmon";
+  meta.maintainers = with lib.maintainers; [ ma27 ];
+  enableOCR = true;
+
+  nodes.machine = { pkgs, ... }: {
+    imports = [ ./common/user-account.nix ];
+    services.clipmon.enable = true;
+    services.getty.autologinUser = "alice";
+    programs.sway.enable = true;
+    environment.systemPackages = with pkgs; [ wl-clipboard procps ];
+    # see tests.sway
+    environment.variables.WLR_RENDERER = "pixman";
+    virtualisation.qemu.options = [ "-vga none -device virtio-gpu-pci" ];
+    programs.bash.loginShellInit = ''
+      if [ "$(tty)" = "/dev/tty1" ]; then
+        mkdir -p ~/.config/sway
+        sed s/Mod4/Mod1/ /etc/sway/config > ~/.config/sway/config
+        echo "exec systemctl --user start graphical-session.target" >> ~/.config/sway/config
+        exec sway
+      fi
+    '';
+    environment.etc."xdg/foot/foot.ini".text = lib.generators.toINI { } {
+      main = {
+        font = "inconsolata:size=14";
+      };
+      colors = rec {
+        foreground = "000000";
+        background = "ffffff";
+        regular2 = foreground;
+      };
+    };
+    fonts.fonts = [ pkgs.inconsolata ];
+  };
+
+  testScript = ''
+    start_all()
+
+    machine.wait_for_unit("multi-user.target")
+    machine.wait_for_file("/run/user/1000/wayland-1")
+    machine.wait_until_succeeds("pgrep sway")
+
+    machine.send_key("alt-ret")
+    machine.wait_for_text("alice@machine")
+
+    machine.send_chars("echo foo | wl-copy -f\n")
+
+    machine.send_key("alt-ret")
+    machine.wait_until_succeeds("test $(pgrep foot | wc -l) = 2")
+    machine.send_chars('echo "clipboard: $(wl-paste)"' + "\n")
+    machine.wait_for_text("clipboard: foo")
+
+    machine.send_key("alt-shift-q")
+    machine.send_key("alt-shift-q")
+
+    machine.wait_until_fails("pgrep foot")
+
+    machine.send_key("alt-ret")
+    machine.wait_for_text("alice@machine")
+    machine.send_chars('echo "clipboard: $(wl-paste)"' + "\n")
+    machine.wait_for_text("clipboard: foo")
+    machine.screenshot("result")
+
+    machine.shutdown()
+  '';
+})
diff --git a/pkgs/tools/wayland/clipmon/default.nix b/pkgs/tools/wayland/clipmon/default.nix
new file mode 100644
index 000000000000..078e44f80d1a
--- /dev/null
+++ b/pkgs/tools/wayland/clipmon/default.nix
@@ -0,0 +1,32 @@
+{ rustPlatform, fetchFromSourcehut, lib, wayland, makeWrapper, nixosTests }:
+
+rustPlatform.buildRustPackage rec {
+  pname = "clipmon";
+  version = "unstable-2022-08-28";
+
+  src = fetchFromSourcehut {
+    owner = "~whynothugo";
+    repo = pname;
+    rev = "2e338fdc2841c3b2de9271d90fcceceda9e45d29";
+    hash = "sha256-bEMgJYz3e2xwMO084bmCT1oZImcmO3xH6rIsjvAxnTA=";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  cargoHash = "sha256-TI7KVj9SOG+RovkzwMBX3lQ0QFKu1AS5nIHzvHXg/SU=";
+
+  passthru.tests = { inherit (nixosTests) clipmon; };
+
+  postInstall = ''
+    wrapProgram $out/bin/clipmon \
+      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ wayland ]}"
+  '';
+
+  meta = with lib; {
+    homepage = "https://git.sr.ht/~whynothugo/clipmon/";
+    description = "Clipboard monitor for Wayland";
+    license = licenses.mit;
+    maintainers = with maintainers; [ ma27 ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e85383132329..69879f19fc05 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4220,6 +4220,8 @@ with pkgs;
 
   clipman = callPackage ../tools/wayland/clipman { };
 
+  clipmon = callPackage ../tools/wayland/clipmon { };
+
   kabeljau = callPackage ../games/kabeljau { };
 
   kanshi = callPackage ../tools/wayland/kanshi { };
