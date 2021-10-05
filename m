From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/79] nixos/containers-next: fix broken machinectl reboot and probably more
Date: Tue, 05 Oct 2021 19:46:33 +0000
Message-ID: <140669.patch.1f9aca838a95@nixpkgs.nixlore.dev>
In-Reply-To: <140669@nixpkgs.nixlore.dev>
References: <140669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140669/commits/1f9aca838a953d4d39f5a9bf00ff43cbaa502b82
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems as systemd ignores `systemd-nspawn@` (the template unit) if an
override exists and a custom unit for the service (i.e.
`systemd-nspawn@containername.service`):

    [root@server:~]# systemctl status systemd-nspawn@ldap
    ● systemd-nspawn@ldap.service
         Loaded: loaded (/nix/store/rm4kigdbzl78iai8jfbgxbslvalk8bwa-unit-systemd-nspawn-ldap.service/systemd-nspawn@ldap.service; linked; vendor preset: enabled)
        Drop-In: /nix/store/fr9zabpvp3077cbb6jnpxm42qxqw9yk2-system-units/systemd-nspawn@.service.d
                 └─overrides.conf
         Active: active (running) since Tue 2021-03-16 15:01:32 UTC; 23min ago

This breaks at least `machinectl reboot` which needs
`RestartForceExitStatus = 133` as setting. For now, I've added all
settings to the module itself.
---
 .../virtualisation/containers-next.nix        | 46 +++++++++++++++----
 nixos/tests/containers-next.nix               |  5 ++
 2 files changed, 42 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/virtualisation/containers-next.nix b/nixos/modules/virtualisation/containers-next.nix
index a371686b92ab..e8dc5f462c07 100644
--- a/nixos/modules/virtualisation/containers-next.nix
+++ b/nixos/modules/virtualisation/containers-next.nix
@@ -490,17 +490,45 @@ in {
             touch /var/lib/machines/${container}/etc/{os-release,machine-id} || true
           '';
 
+          partOf = [ "machines.target" ];
+          before = [ "machines.target" ];
+
           ${reloadProp} = true;
 
-          serviceConfig = mkIf (activation.strategy == "reload") {
-            ExecReload = if activation.reloadScript != null
-              then "${activation.reloadScript}"
-              else "${pkgs.writeShellScriptBin "activate" ''
-                pid=$(machinectl show ${container} --value --property Leader)
-                ${pkgs.utillinux}/bin/nsenter -t "$pid" -m -u -i -n -p \
-                  -- ${images.${container}.container.config.system.build.toplevel}/bin/switch-to-configuration test
-              ''}/bin/activate";
-          };
+          serviceConfig = mkMerge [
+            {
+              # Inherit settings from `systemd-nspawn@.service`.
+              # Workaround since settings from `systemd-nspawn@.service`-settings are not
+              # picked up if an override exists and `systemd-nspawn@ldap` exists.
+              RestartForceExitStatus = 133;
+              RequiresMountFor = "/var/lib/machines/${container}";
+              Type = "notify";
+              Delegate = "yes";
+              TasksMax = 16384;
+              WatchdogSec = "3min";
+              SuccessExitStatus = 133;
+              KillMode = "mixed";
+              DevicePolicy = "closed";
+              DeviceAllow = [
+                "/dev/net/tun rwm"
+                "char-pts rw"
+                "/dev/loop-control rw"
+                "block-loop rw"
+                "block-blkext rw"
+                "/dev/mapper/control rw"
+                "block-device-mapper rw"
+              ];
+            }
+            (mkIf (activation.strategy == "reload") {
+              ExecReload = if activation.reloadScript != null
+                then "${activation.reloadScript}"
+                else "${pkgs.writeShellScriptBin "activate" ''
+                  pid=$(machinectl show ${container} --value --property Leader)
+                  ${pkgs.utillinux}/bin/nsenter -t "$pid" -m -u -i -n -p \
+                    -- ${images.${container}.container.config.system.build.toplevel}/bin/switch-to-configuration test
+                ''}/bin/activate";
+            })
+          ];
         }
       ));
     };
diff --git a/nixos/tests/containers-next.nix b/nixos/tests/containers-next.nix
index 189b10c540af..20f9f09648a7 100644
--- a/nixos/tests/containers-next.nix
+++ b/nixos/tests/containers-next.nix
@@ -281,6 +281,11 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
         client.wait_until_succeeds("ping fd24::2 -c3 >&2")
         client.succeed("curl -sSf 'http://[fd24::2]' | grep -q 'Welcome to nginx'")
 
+    with subtest("machinectl reboot"):
+        server.succeed("machinectl reboot container0")
+        server.wait_until_fails("ping -4 container0 -c3 >&2")
+        server.wait_until_succeeds("ping -4 container0 -c3 >&2")
+
     with subtest("Dynamic networking"):
         # Test IPv4LL, DHCP & SLAAC addrs reachability.
         server.wait_until_succeeds("ping -6 -c3 container1 >&2")
