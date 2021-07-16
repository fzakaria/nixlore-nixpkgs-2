From: "Ben Price" <ben@brprice.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/tests/vm: init
Date: Fri, 16 Jul 2021 16:36:01 +0000
Message-ID: <130383.patch.0cdd514ee7df@nixpkgs.nixlore.dev>
In-Reply-To: <130383@nixpkgs.nixlore.dev>
References: <130383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130383/commits/0cdd514ee7df50ed739e64451672ed80f1e3bd19
X-GitHub-Login: brprice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Test that the nix store in a vm has properly registered the vm's
closure.
---
 nixos/tests/all-tests.nix |  1 +
 nixos/tests/vm.nix        | 37 +++++++++++++++++++++++++++++++++++++
 2 files changed, 38 insertions(+)
 create mode 100644 nixos/tests/vm.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index d8d9a821ef9b..ed24560dc054 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -710,6 +710,7 @@ in {
   victoriametrics = handleTest ./victoriametrics.nix {};
   vikunja = handleTest ./vikunja.nix {};
   virtualbox = handleTestOn ["x86_64-linux"] ./virtualbox.nix {};
+  vm = handleTest ./vm.nix {};
   vscodium = discoverTests (import ./vscodium.nix);
   vsftpd = handleTest ./vsftpd.nix {};
   warzone2100 = handleTest ./warzone2100.nix {};
diff --git a/nixos/tests/vm.nix b/nixos/tests/vm.nix
new file mode 100644
index 000000000000..49dd36c16168
--- /dev/null
+++ b/nixos/tests/vm.nix
@@ -0,0 +1,37 @@
+{ system, pkgs }:
+
+with import ../lib/testing-python.nix { inherit system pkgs; };
+let testStoreSharing = { useBootLoader, initrdSystemd }: makeTest  {
+  name = "vm";
+  meta = with pkgs.lib.maintainers; {
+    maintainers = [ brprice ];
+  };
+
+  nodes.machine =
+    { pkgs, lib, ... }:
+    {
+      imports = [ ../modules/virtualisation/qemu-vm.nix ];
+      virtualisation.useBootLoader = useBootLoader;
+      boot.initrd.systemd.enable = initrdSystemd;
+    };
+
+  testScript = ''
+      machine.wait_for_unit("multi-user.target")
+
+      with subtest("current-system roots"):
+          machine.succeed("nix-store --query /run/current-system --roots | grep -q -F '/run/current-system'")
+
+      with subtest("all roots"):
+          machine.succeed("test $(nix-store --gc --print-roots | wc -l) -ge 1")
+
+      with subtest("dump db"):
+          machine.succeed("test $(nix-store --dump-db | wc -l) -ge 1")
+  '';
+};
+in
+{
+  noBootLoader = testStoreSharing {useBootLoader = false; initrdSystemd = false;};
+  withBootLoader = testStoreSharing {useBootLoader = true; initrdSystemd = false;};
+  noBootLoaderInitrdSystemd = testStoreSharing {useBootLoader = false; initrdSystemd = true;};
+  withBootLoaderInitrdSystemd = testStoreSharing {useBootLoader = true; initrdSystemd = true;};
+}
