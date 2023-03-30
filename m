From: "John Soo" <john.soo@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixosTests.user-home-mounts: introduce test for user homes on mounts
Date: Thu, 30 Mar 2023 16:50:39 +0000
Message-ID: <223932.patch.31361e90bc15@nixpkgs.nixlore.dev>
In-Reply-To: <223932@nixpkgs.nixlore.dev>
References: <223932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223932/commits/31361e90bc151eba286ffcdafdaed89df7c77de6
X-GitHub-Login: jsoo1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix        |  1 +
 nixos/tests/user-home-mounts.nix | 87 ++++++++++++++++++++++++++++++++
 2 files changed, 88 insertions(+)
 create mode 100644 nixos/tests/user-home-mounts.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 3167a865fc9d..52f798865072 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -736,6 +736,7 @@ in {
   usbguard = handleTest ./usbguard.nix {};
   user-activation-scripts = handleTest ./user-activation-scripts.nix {};
   user-home-mode = handleTest ./user-home-mode.nix {};
+  user-home-mounts = handleTest ./user-home-mounts.nix {};
   uwsgi = handleTest ./uwsgi.nix {};
   v2ray = handleTest ./v2ray.nix {};
   varnish60 = handleTest ./varnish.nix { package = pkgs.varnish60; };
diff --git a/nixos/tests/user-home-mounts.nix b/nixos/tests/user-home-mounts.nix
new file mode 100644
index 000000000000..5d70a03cc995
--- /dev/null
+++ b/nixos/tests/user-home-mounts.nix
@@ -0,0 +1,87 @@
+# This tests for race conditions creating home directories mounted
+# in a few different ways
+
+let
+  alice = {
+    isNormalUser = true;
+    name = "alice";
+    group = "users";
+    home = "/home/alice";
+    homeMode = "755";
+  };
+
+  bob = {
+    isNormalUser = true;
+    name = "bob";
+    group = "users";
+    home = "${mounts.auto}/bob";
+    homeMode = "700";
+  };
+
+  cara = {
+    isNormalUser = true;
+    name = "cara";
+    group = "users";
+    home = "${mounts.nfs}/cara";
+    homeMode = "755";
+  };
+
+  mounts = { nfs = "/mnt/nfs"; auto = "/mnt/auto"; };
+in
+import ./make-test-python.nix ({ lib, ... }: {
+  name = "user-home-mounts";
+
+  meta.maintainers = [ lib.maintainers.jsoo1 ];
+
+  nodes = {
+    machine = {
+      users.users = { inherit alice bob cara; };
+
+      systemd.automounts = [{ where = mounts.auto; }];
+
+      virtualisation.fileSystems."${mounts.nfs}" = {
+        device = "nfs:/export";
+        fsType = "nfs";
+      };
+    };
+
+    nfs = {
+      networking.firewall.allowedTCPPorts = [ 2049 ];
+
+      virtualisation.fileSystems."/export" = {
+        device = "/home";
+        options = [ "bind" ];
+      };
+
+      services.nfs.server = {
+        enable = true;
+        exports = ''
+          /export machine(rw,no_root_squash,sync)
+        '';
+      };
+    };
+  };
+
+  testScript = ''
+    nfs.wait_for_unit("nfs-mountd.service")
+    machine.wait_for_unit("remote-fs.target")
+    machine.wait_for_unit("multi-user.target")
+
+    with subtest("local"):
+        alice_out = machine.succeed("stat -c '%U %G %a' ${alice.home}")
+        assert alice_out.strip() == "${alice.name} ${alice.group} ${alice.homeMode}", f"alice's home failed, got: {alice_out}"
+
+    with subtest("automount"):
+        machine.succeed("ls ${mounts.auto}")
+        bob_out = machine.succeed("stat -c '%U %G %a' ${bob.home}")
+        assert bob_out.strip() == "${bob.name} ${bob.group} ${bob.homeMode}", f"bob's home failed, got: {bob_out}"
+
+    with subtest("nfs is not supported"):
+        # just make sure nfs is working
+        machine.succeed("mkdir ${mounts.nfs}/foo")
+        nfs.succeed("stat /export/foo")
+
+        # nfs mounts are expected to overwrite tmpfiles.d homes
+        machine.fail("stat -c '%U %G %a' ${cara.home}")
+  '';
+})
