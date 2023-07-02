From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos: Add test for crash kernel
Date: Sun, 02 Jul 2023 19:17:19 +0000
Message-ID: <241156.patch.9a5a98e62f12@nixpkgs.nixlore.dev>
In-Reply-To: <241156@nixpkgs.nixlore.dev>
References: <241156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241156/commits/9a5a98e62f12894459d41f028929d7352777394b
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix |  1 +
 nixos/tests/crashdump.nix | 24 ++++++++++++++++++++++++
 2 files changed, 25 insertions(+)
 create mode 100644 nixos/tests/crashdump.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index d62a4dd49fbf..d2763f82655f 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -200,6 +200,7 @@ in {
   corerad = handleTest ./corerad.nix {};
   coturn = handleTest ./coturn.nix {};
   couchdb = handleTest ./couchdb.nix {};
+  crashdump = handleTest ./crashdump.nix {};
   cri-o = handleTestOn ["aarch64-linux" "x86_64-linux"] ./cri-o.nix {};
   cups-pdf = handleTest ./cups-pdf.nix {};
   custom-ca = handleTest ./custom-ca.nix {};
diff --git a/nixos/tests/crashdump.nix b/nixos/tests/crashdump.nix
new file mode 100644
index 000000000000..cc4579d50946
--- /dev/null
+++ b/nixos/tests/crashdump.nix
@@ -0,0 +1,24 @@
+import ./make-test-python.nix ({ lib, pkgs, ... }: {
+  name = "crashdump";
+
+  nodes.machine = { config, ... }: {
+    boot.crashDump = {
+      enable = true;
+      kernelParams = config.boot.kernelParams ++ ["1"];
+    };
+  };
+
+  testScript = ''
+    machine.wait_for_unit("sysinit.target")
+
+    # /var/lib/nixos/ files get corrupted if you crash before changes
+    # from the users-groups activation script sync
+    machine.succeed("sync")
+
+    machine.execute("echo c > /proc/sysrq-trigger &", check_output=False)
+    machine.connected = False
+    machine.connect()
+    machine.wait_for_unit("rescue.target")
+    machine.succeed("stat /proc/vmcore")
+  '';
+})
