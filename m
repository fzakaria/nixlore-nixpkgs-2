From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/79] nixos/containers-next: fix eval after 21.05 breaking changes
Date: Tue, 05 Oct 2021 19:46:41 +0000
Message-ID: <140669.patch.184f470672e7@nixpkgs.nixlore.dev>
In-Reply-To: <140669@nixpkgs.nixlore.dev>
References: <140669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140669/commits/184f470672e734d095d58d1d0cf4f59739c58df4
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`stdenv.lib` and `pkgs.utillinux` are deprecated now and cause an
error when disallowing aliases (which is the default when evaluating
nixpkgs).
---
 .../modules/virtualisation/containers-next.nix  |  5 +++--
 nixos/tests/container-migration.nix             |  2 +-
 nixos/tests/containers-config-activation.nix    | 17 +++++++++--------
 nixos/tests/containers-next.nix                 | 13 +++++++++++--
 4 files changed, 24 insertions(+), 13 deletions(-)

diff --git a/nixos/modules/virtualisation/containers-next.nix b/nixos/modules/virtualisation/containers-next.nix
index 772f59343c0f..163d0b207ae4 100644
--- a/nixos/modules/virtualisation/containers-next.nix
+++ b/nixos/modules/virtualisation/containers-next.nix
@@ -515,11 +515,12 @@ in {
               # picked up if an override exists and `systemd-nspawn@ldap` exists.
               RestartForceExitStatus = 133;
               Type = "notify";
-              Delegate = "yes";
               TasksMax = 16384;
               WatchdogSec = "3min";
               SuccessExitStatus = 133;
+              Delegate = "yes";
               KillMode = "mixed";
+              Slice = "machine.slice";
               DevicePolicy = "closed";
               DeviceAllow = [
                 "/dev/net/tun rwm"
@@ -537,7 +538,7 @@ in {
                 then "${activation.reloadScript}"
                 else "${pkgs.writeShellScriptBin "activate" ''
                   pid=$(machinectl show ${container} --value --property Leader)
-                  ${pkgs.utillinux}/bin/nsenter -t "$pid" -m -u -i -n -p \
+                  ${pkgs.util-linux}/bin/nsenter -t "$pid" -m -u -i -n -p \
                     -- ${images.${container}.container.config.system.build.toplevel}/bin/switch-to-configuration test
                 ''}/bin/activate";
             })
diff --git a/nixos/tests/container-migration.nix b/nixos/tests/container-migration.nix
index 35d73274de57..fa3df7c96b81 100644
--- a/nixos/tests/container-migration.nix
+++ b/nixos/tests/container-migration.nix
@@ -23,7 +23,7 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: let
   };
 in {
   name = "container-migration";
-  meta = with pkgs.stdenv.lib.maintainers; {
+  meta = with pkgs.lib.maintainers; {
     maintainers = [ ma27 ];
   };
 
diff --git a/nixos/tests/containers-config-activation.nix b/nixos/tests/containers-config-activation.nix
index 7f8d19ed24b1..29bbfade1c66 100644
--- a/nixos/tests/containers-config-activation.nix
+++ b/nixos/tests/containers-config-activation.nix
@@ -38,7 +38,7 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: let
   };
 in {
   name = "container-tests";
-  meta = with pkgs.stdenv.lib.maintainers; {
+  meta = with pkgs.lib.maintainers; {
     maintainers = [ ma27 ];
   };
 
@@ -66,12 +66,12 @@ in {
         }
       ];
 
-      systemd.nspawn.restart.filesConfig.BindReadOnly = [ "/etc:/tmp" ];
-      systemd.nspawn.reload.filesConfig.BindReadOnly = [ "/etc:/tmp" ];
+      systemd.nspawn.restart.filesConfig.BindReadOnly = [ "/etc:/foo" ];
+      systemd.nspawn.reload.filesConfig.BindReadOnly = [ "/etc:/foo" ];
     };
     configchange2 = {
       imports = [ configchange ];
-      systemd.nspawn.dynamic.filesConfig.BindReadOnly = [ "/etc:/tmp" ];
+      systemd.nspawn.dynamic.filesConfig.BindReadOnly = [ "/etc:/foo" ];
       nixos.containers.instances = {
         new = {
           network.v4.static.containerPool = [ "10.231.150.2/24" ];
@@ -106,13 +106,14 @@ in {
 
         for m in ['reload', 'restart']:
             base.fail(
-                f"systemd-run -M {m} --pty --quiet -- /bin/sh --login -c 'test -e /tmp/systemd'"
+                f"systemd-run -M {m} --pty --quiet -- /bin/sh --login -c 'test -e /foo/systemd'"
             )
 
     with subtest("Activate changes"):
         act_output = base.succeed(
             "${change}/bin/switch-to-configuration test 2>&1 | tee /dev/stderr"
         ).split('\n')
+        base.succeed("sleep 10")
 
         units = {}
         for state in ['stopping', 'starting', 'restarting', 'reloading']:
@@ -144,12 +145,12 @@ in {
 
         base.wait_until_succeeds("ping -c3 10.231.138.2 >&2")
         base.succeed(
-            f"systemd-run -M restart --pty --quiet -- /bin/sh --login -c 'test -e /tmp/systemd'"
+            f"systemd-run -M restart --pty --quiet -- /bin/sh --login -c 'test -e /foo/systemd'"
         )
 
         # A reload is forced for this machine, but a reload doesn't refresh bind mounts.
         base.fail(
-            f"systemd-run -M reload --pty --quiet -- /bin/sh --login -c 'test -e /tmp/systemd'"
+            f"systemd-run -M reload --pty --quiet -- /bin/sh --login -c 'test -e /foo/systemd'"
         )
 
     with subtest("More changes"):
@@ -160,7 +161,7 @@ in {
         base.wait_until_succeeds(f"ping -c3 10.231.136.2 >&2")
 
         base.succeed(
-            f"systemd-run -M dynamic --pty --quiet -- /bin/sh --login -c 'test -e /tmp/systemd'"
+            f"systemd-run -M dynamic --pty --quiet -- /bin/sh --login -c 'test -e /foo/systemd'"
         )
 
         base.wait_until_succeeds("ping -c3 10.231.150.2 >&2")
diff --git a/nixos/tests/containers-next.nix b/nixos/tests/containers-next.nix
index 01fd426a6401..5487180e2761 100644
--- a/nixos/tests/containers-next.nix
+++ b/nixos/tests/containers-next.nix
@@ -3,7 +3,7 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: let
     snakeOilPrivateKey snakeOilPublicKey;
 in {
   name = "container-tests";
-  meta = with pkgs.stdenv.lib.maintainers; {
+  meta = with pkgs.lib.maintainers; {
     maintainers = [ ma27 ];
   };
 
@@ -168,9 +168,13 @@ in {
       container0 = {
         network.v6.static = {
           containerPool = [ "fd24::2/64" ];
+            hostAddresses = [
+              "fd24::3/64"
+            ];
         };
         network.v6.addrPool = lib.mkForce [];
         config = { pkgs, ... }: {
+          environment.systemPackages = [ pkgs.tcpdump pkgs.tmux pkgs.dnsutils ];
           networking.firewall.allowedTCPPorts = [ 80 ];
           systemd.services.systemd-networkd.environment.SYSTEMD_LOG_LEVEL = "debug";
           services.openssh.enable = true;
@@ -245,7 +249,12 @@ in {
     # proxies NDP traffic of container IPs.
     services.ndppd = {
       enable = true;
-      proxies.eth1.rules."fd24::2/128" = {};
+      #proxies.ve-container0.rules."fd24::1/64" = {};
+      #proxies.ve-container0.rules."fd24::2/64" = {};
+      #proxies.ve-container0.rules."fd24::3/64" = {};
+      #proxies.eth1.rules."fd24::1/64" = {};
+      proxies.eth1.rules."fd24::2/64" = {};
+      #proxies.eth1.rules."fd24::3/64" = {};
     };
 
     programs.mtr.enable = true;
