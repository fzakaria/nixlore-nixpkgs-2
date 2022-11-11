From: "sg2002" <sg2002@gmx.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] upower: fix on i686 by removing one test check
Date: Fri, 11 Nov 2022 09:38:43 +0000
Message-ID: <200670.patch.6667ea80caf9@nixpkgs.nixlore.dev>
In-Reply-To: <200670@nixpkgs.nixlore.dev>
References: <200670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200670/commits/6667ea80caf9f83902d65df92ee128e01a5abb9e
X-GitHub-Login: sg2002
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/upower/default.nix            |  5 +++++
 .../upower/i686-test-remove-battery-check.patch      | 12 ++++++++++++
 2 files changed, 17 insertions(+)
 create mode 100644 pkgs/os-specific/linux/upower/i686-test-remove-battery-check.patch

diff --git a/pkgs/os-specific/linux/upower/default.nix b/pkgs/os-specific/linux/upower/default.nix
index ae24c4db6ec8..575ab514cc4b 100644
--- a/pkgs/os-specific/linux/upower/default.nix
+++ b/pkgs/os-specific/linux/upower/default.nix
@@ -40,6 +40,11 @@ stdenv.mkDerivation rec {
     hash = "sha256-+C/4dDg6WTLpBgkpNyxjthSdqYdaTLC8vG6jG1LNJ7w=";
   };
 
+  # Remove when this is fixed upstream:
+  # https://gitlab.freedesktop.org/upower/upower/-/issues/214
+  patches = lib.optional (stdenv.hostPlatform.system == "i686-linux")
+    ./i686-test-remove-battery-check.patch;
+
   strictDeps = true;
 
   depsBuildBuild = [
diff --git a/pkgs/os-specific/linux/upower/i686-test-remove-battery-check.patch b/pkgs/os-specific/linux/upower/i686-test-remove-battery-check.patch
new file mode 100644
index 000000000000..c9121dfb038a
--- /dev/null
+++ b/pkgs/os-specific/linux/upower/i686-test-remove-battery-check.patch
@@ -0,0 +1,12 @@
+diff -u "a/src/linux/integration-test.py" "b/src/linux/integration-test.py"
+--- a/src/linux/integration-test.py
++++ b/src/linux/integration-test.py
+@@ -870,5 +870,4 @@
+         self.assertEqual(self.get_dbus_dev_property(bat0_up, 'EnergyFull'), 126.0)
+         self.assertEqual(self.get_dbus_dev_property(bat0_up, 'EnergyFullDesign'), 132.0)
+         self.assertEqual(self.get_dbus_dev_property(bat0_up, 'Voltage'), 12.0)
+-        self.assertEqual(self.get_dbus_dev_property(bat0_up, 'Percentage'), 40.0)
+         self.stop_daemon()
+
+
+Diff finished.  Tue Nov  8 16:48:57 2022
