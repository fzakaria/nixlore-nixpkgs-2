From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/18] WIP: nixos/tests/mycroft: init
Date: Thu, 24 Feb 2022 00:29:36 +0000
Message-ID: <161596.patch.ebd8d07e84c9@nixpkgs.nixlore.dev>
In-Reply-To: <161596@nixpkgs.nixlore.dev>
References: <161596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161596/commits/ebd8d07e84c9623cd0c8b544ca7f57953497899e
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix |  1 +
 nixos/tests/mycroft.nix   | 23 +++++++++++++++++++++++
 2 files changed, 24 insertions(+)
 create mode 100644 nixos/tests/mycroft.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 57c17508aab6..e4698ce3a090 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -330,6 +330,7 @@ in
   munin = handleTest ./munin.nix {};
   mutableUsers = handleTest ./mutable-users.nix {};
   mxisd = handleTest ./mxisd.nix {};
+  mycroft = handleTest ./mycroft.nix {};
   mysql = handleTest ./mysql/mysql.nix {};
   mysql-autobackup = handleTest ./mysql/mysql-autobackup.nix {};
   mysql-backup = handleTest ./mysql/mysql-backup.nix {};
diff --git a/nixos/tests/mycroft.nix b/nixos/tests/mycroft.nix
new file mode 100644
index 000000000000..7620b14bc956
--- /dev/null
+++ b/nixos/tests/mycroft.nix
@@ -0,0 +1,23 @@
+import ./make-test-python.nix ({ pkgs, lib, ... }:
+
+with lib;
+
+{
+  name = "mycroft";
+  meta.maintainers = teams.mycroft.members;
+
+  machine = { pkgs, ... }:
+  {
+    services.mycroft = {
+      enable = true;
+      settings = {};
+    };
+  };
+
+  testScript = ''
+    machine.wait_for_unit("mycroft.target")
+
+    machine.wait_for_open_port(18181)
+    machine.succeed("curl --fail http://localhost:18181/gui")
+  '';
+})
