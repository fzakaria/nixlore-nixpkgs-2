From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd-network not active in stage2 when `boot.initrd.network.flushBeforeStage2 = false`
Date: Mon, 05 Jun 2023 20:38:39 +0000
Message-ID: <236146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236146
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When using systemd-networkd to manage network devices together with stage1 systemd, the networkd daemon doesn't survive switching to stage2 if `boot.initrd.network.flushBeforeStage2 = false;`.

Specifically, `systemd.network.enable = true;` should be enabled and some other networking devices should be configured. I've included a patch for the `systemd-initrd-networkd` test below that formalizes this.

### Steps To Reproduce

Apply this patch to the nixpkgs tests and run `nix-build -A nixosTests.systemd-initrd-networkd`:

```diff
diff --git a/nixos/tests/systemd-initrd-networkd.nix b/nixos/tests/systemd-initrd-networkd.nix
index 00ecbec5613..dd77fd2bc8b 100644
--- a/nixos/tests/systemd-initrd-networkd.nix
+++ b/nixos/tests/systemd-initrd-networkd.nix
@@ -18,6 +18,45 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
         inherit script;
       };
     };
+
+    mkNetworkdFlushTest = flush: script: { config, lib, ... }: {
+      networking.useDHCP = lib.mkForce false;
+      boot.initrd.network.flushBeforeStage2 = flush;
+      boot.initrd.systemd.network = {
+        enable = true;
+        networks = {inherit (config.systemd.network.networks) "10-extra-1";};
+      };
+
+      systemd.network.enable = true;
+      systemd.network.netdevs."10-extra-1".netdevConfig = {
+        Name = "extra-1";
+        Kind = "dummy";
+      };
+      systemd.network.networks."10-extra-1" = {
+        matchConfig.Name = "extra-1";
+        address = [ "172.31.0.1/32" "fc00:172:31::1/128" ];
+        linkConfig.RequiredForOnline = "routable";
+      };
+
+      systemd.network.netdevs."10-extra-2".netdevConfig = {
+        Name = "extra-2";
+        Kind = "dummy";
+      };
+      systemd.network.networks."10-extra-2" = {
+        matchConfig.Name = "extra-2";
+        address = [ "172.31.0.2/32" "fc00:172:31::2/128" ];
+        linkConfig.RequiredForOnline = "routable";
+      };
+
+      systemd.services.check-flush = {
+        requiredBy = ["multi-user.target"];
+        before = ["network-pre.target" "multi-user.target"];
+        unitConfig.DefaultDependencies = false;
+        serviceConfig.Type = "oneshot";
+        path = [ pkgs.iproute2 pkgs.iputils pkgs.gnugrep ];
+        inherit script;
+      };
+    };
   in {
     basic = { ... }: {
       boot.initrd.network.enable = true;
@@ -59,6 +98,20 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
         exit 1
       fi
     '';
+
+    networkdDoFlush = mkNetworkdFlushTest true ''
+      if ip addr | grep 172.31.0.1; then
+        echo "Network configuration survived switch-root; flushBeforeStage2 failed"
+        exit 1
+      fi
+    '';
+
+    networkdDontFlush = mkNetworkdFlushTest false ''
+      if ! (ip addr | grep 172.31.0.1); then
+        echo "Network configuration didn't survive switch-root"
+        exit 1
+      fi
+    '';
   };

   testScript = ''
@@ -66,9 +119,20 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
     basic.wait_for_unit("multi-user.target")
     doFlush.wait_for_unit("multi-user.target")
     dontFlush.wait_for_unit("multi-user.target")
+
     # Make sure the systemd-network user was set correctly in initrd
     basic.succeed("[ $(stat -c '%U,%G' /run/systemd/netif/links) = systemd-network,systemd-network ]")
     basic.succeed("ip addr show >&2")
     basic.succeed("ip route show >&2")
+
+    networkdDoFlush.wait_for_unit("multi-user.target")
+    networkdDoFlush.succeed("ip addr show extra-1 >&2")
+    networkdDoFlush.succeed("ip addr show extra-2 >&2")
+    networkdDoFlush.succeed("systemctl status systemd-networkd.service | grep 'Active: active'")
+
+    networkdDontFlush.wait_for_unit("multi-user.target")
+    networkdDontFlush.succeed("ip addr show extra-1 >&2")
+    networkdDontFlush.succeed("ip addr show extra-2 >&2")
+    networkdDontFlush.succeed("systemctl status systemd-networkd.service | grep 'Active: active'")
   '';
 })
```

### Expected behavior

systemd-network lives even if boot.initrd.network.flushBeforeStage2 is false.

### Notify maintainers

CC @ElvishJerricco

---
GitHub: https://github.com/NixOS/nixpkgs/issues/236146
