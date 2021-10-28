From: "Patrick Hilhorst" <git@hilhorst.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixosTests.qt-wayland: init
Date: Thu, 28 Oct 2021 11:33:30 +0000
Message-ID: <143359.patch.ad14ef2886ad@nixpkgs.nixlore.dev>
In-Reply-To: <143359@nixpkgs.nixlore.dev>
References: <143359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143359/commits/ad14ef2886ad80d1817f9519c6f94c7967b8ba15
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix  |  1 +
 nixos/tests/qt-wayland.nix | 31 +++++++++++++++++++++++++++++++
 2 files changed, 32 insertions(+)
 create mode 100644 nixos/tests/qt-wayland.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 9e5dbf1052bb..15c0ab8dbd22 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -383,6 +383,7 @@ in
   prowlarr = handleTest ./prowlarr.nix {};
   pt2-clone = handleTest ./pt2-clone.nix {};
   qboot = handleTestOn ["x86_64-linux" "i686-linux"] ./qboot.nix {};
+  qt-wayland = handleTest ./qt-wayland.nix {};
   quorum = handleTest ./quorum.nix {};
   rabbitmq = handleTest ./rabbitmq.nix {};
   radarr = handleTest ./radarr.nix {};
diff --git a/nixos/tests/qt-wayland.nix b/nixos/tests/qt-wayland.nix
new file mode 100644
index 000000000000..6ce2b9fc7c16
--- /dev/null
+++ b/nixos/tests/qt-wayland.nix
@@ -0,0 +1,31 @@
+import ./make-test-python.nix ({ pkgs, ...} :
+
+{
+  name = "qt-wayland";
+  meta = with pkgs.lib.maintainers; {
+    maintainers = [ synthetica ];
+  };
+
+  machine = { ... }:
+
+  {
+    imports = [ ./common/wayland-cage.nix ];
+    services.cage = {
+      program = "${pkgs.lxqt.qterminal}/bin/qterminal";
+      package = pkgs.cage.override { xwayland = null; };
+    };
+  };
+
+  enableOCR = true;
+
+  testScript = { nodes, ... }: let
+    user = nodes.machine.config.users.users.alice;
+  in ''
+    with subtest("Wait for cage to boot up"):
+        start_all()
+        machine.wait_for_file("/run/user/${toString user.uid}/wayland-0.lock")
+        machine.wait_until_succeeds("pgrep qterminal")
+        machine.wait_for_text("alice@machine")
+        machine.screenshot("screen")
+  '';
+})
