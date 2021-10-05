From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/79] nixos/switch-to-configuration: fix a few problems with nspawn instances
Date: Tue, 05 Oct 2021 19:46:47 +0000
Message-ID: <140669.patch.10214d0b2cb2@nixpkgs.nixlore.dev>
In-Reply-To: <140669@nixpkgs.nixlore.dev>
References: <140669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140669/commits/10214d0b2cb2a59d0129c071798b1d4c2c89c2e8
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Config activation of declarative containers used to be error-prone in
some cases:

* If a machine was powered off and had its config changed, the
  activation broke like this:

      systemd-nspawn@ldap.service is not active, cannot reload.

  The easiest workaround is to just skip inactive containers. The
  host-side configuration - i.e. the `nspawn`-unit and (optionally) the
  network configuration - is still activated and will be used on the
  next start.

* Sometimes, `systemd-nspawn@`-instances are marked to be started by the
  diffing-code. This should not happen since `systemd-nspawn@`-instances
  are now treated specially which means that these will only be started
  if they're newly added.

* If both `dbus.service` and an arbitrary container will be reloaded in
  the same transaction (i.e. in the same `systemctl reload`-call) this
  will freeze the system making it unreachable even via `ssh(1)` for
  about two minutes and leaving the following errors in the log:

      Sep 11 21:32:16 roflmayr systemd[1]: Reloading D-Bus System Message Bus.
      Sep 11 21:32:41 roflmayr dbus-send[1868379]: Error org.freedesktop.DBus.Error.NoReply: Did not receive a reply. Possible causes include: the remote application did not send a reply, the message bus security policy blocked the reply, the reply timeout expired, or the network connection was broken.
      Sep 11 21:32:41 roflmayr systemd[1]: dbus.service: Control process exited, code=exited, status=1/FAILURE
      Sep 11 21:32:41 roflmayr systemd[1]: Reload failed for D-Bus System Message Bus.

  While I'm not entirely sure what's going on here, I realized that this
  issue disappears if all services that are scheduled for reload are
  processed before the containers. I guess that this avoids host-side
  system-services interfering with a container's system-manager.
---
 .../activation/switch-to-configuration.pl     | 42 ++++++++++++++++---
 nixos/tests/containers-config-activation.nix  | 17 +++++++-
 2 files changed, 52 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/system/activation/switch-to-configuration.pl b/nixos/modules/system/activation/switch-to-configuration.pl
index f138b5d93b0c..e222e62ea7b8 100644
--- a/nixos/modules/system/activation/switch-to-configuration.pl
+++ b/nixos/modules/system/activation/switch-to-configuration.pl
@@ -228,12 +228,14 @@ sub handleModifiedUnit {
                 # We write this to a file to ensure that the
                 # service gets restarted if we're interrupted.
                 if (!$socketActivated) {
-                    $unitsToStart->{$unit} = 1;
-                    recordUnit($startListFile, $unit);
+                    if (index($unit, "systemd-nspawn@") == -1) {
+                        $unitsToStart->{$unit} = 1;
+                        recordUnit($startListFile, $unit);
+                    }
                 }
 
                 if (index($unit, "systemd-nspawn@") == -1) {
-                    $unitsToStop{$unit} = 1;
+                    $unitsToStop->{$unit} = 1;
                 }
             }
         }
@@ -290,6 +292,15 @@ sub compareNspawnUnits {
     return (0, $contentsNew->{'X-ActivationStrategy'}[0] // "dynamic");
 }
 
+my $activeContainersOut = `machinectl list`;
+sub isContainerRunning {
+    my ($name) = @_;
+    if (index($activeContainersOut, $name) != -1) {
+        return 1;
+    }
+    return 0;
+}
+
 my @currentNspawnUnits = glob("/etc/systemd/nspawn/*.nspawn");
 my @upcomingNspawnUnits = glob("$out/etc/systemd/nspawn/*.nspawn");
 foreach (@upcomingNspawnUnits) {
@@ -303,7 +314,9 @@ foreach (@upcomingNspawnUnits) {
             my ($eq, $strategy) = compareNspawnUnits($orig, $_);
             if ($strategy ne "none") {
                 if ($strategy ne "restart" and ($eq == 0 or $strategy eq "reload")) {
-                    $unitsToReload{$unitName} = 1;
+                    if (isContainerRunning($unit) == 1) {
+                        $unitsToReload{$unitName} = 1;
+                    }
                 } elsif ($eq == 1) {
                     $unitsToRestart{$unitName} = 1;
                 }
@@ -567,8 +580,25 @@ system("@systemd@/bin/systemd-tmpfiles", "--create", "--remove", "--exclude-pref
 # Reload units that need it. This includes remounting changed mount
 # units.
 if (scalar(keys %unitsToReload) > 0) {
-    print STDERR "reloading the following units: ", join(", ", sort(keys %unitsToReload)), "\n";
-    system("@systemd@/bin/systemctl", "reload", "--", sort(keys %unitsToReload)) == 0 or $res = 4;
+    my @to_reload = sort(keys %unitsToReload);
+    my (@services, @containers);
+    print STDERR "reloading the following units: ", join(", ", @to_reload), "\n";
+    foreach my $s (@to_reload) {
+        if (index($s, "systemd-nspawn@") == 0) {
+            push @containers, $s;
+        } else {
+            push @services, $s;
+        }
+    }
+
+    # Reloading containers & dbus.service in the same transaction causes
+    # the system to stall for about 1 minute.
+    if (scalar(@services) > 0) {
+        system("@systemd@/bin/systemctl", "reload", "--", @services) == 0 or $res = 4;
+    }
+    if (scalar(@containers) > 0) {
+        system("@systemd@/bin/systemctl", "reload", "--", @containers) == 0 or $res = 4;
+    }
     unlink($reloadListFile);
     unlink($reloadByActivationFile);
 }
diff --git a/nixos/tests/containers-config-activation.nix b/nixos/tests/containers-config-activation.nix
index 29bbfade1c66..16dabca4e59d 100644
--- a/nixos/tests/containers-config-activation.nix
+++ b/nixos/tests/containers-config-activation.nix
@@ -28,6 +28,12 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: let
     network.v4.static.hostAddresses = [ "10.231.140.1/24" ];
   };
 
+  instances.dynamic2 = {
+    activation.strategy = "dynamic";
+    network.v4.static.containerPool = [ "10.231.141.2/24" ];
+    network.v4.static.hostAddresses = [ "10.231.141.1/24" ];
+  };
+
   testvm = { ... }: {
     systemd.services.systemd-networkd.environment.SYSTEMD_LOG_LEVEL = "debug";
     networking = {
@@ -64,6 +70,11 @@ in {
             networking.firewall.allowedTCPPorts = [ 80 ];
           };
         }
+        {
+          dynamic2.config = {
+            services.nginx.enable = true;
+          };
+        }
       ];
 
       systemd.nspawn.restart.filesConfig.BindReadOnly = [ "/etc:/foo" ];
@@ -99,7 +110,7 @@ in {
         for i in ['dynamic', 'teststop', 'restart', 'reload']:
             assert i in available, f"Expected machine {i} in `machinectl output!"
 
-        for i in range(136, 141):
+        for i in range(136, 142):
             base.wait_until_succeeds(f"ping -c3 10.231.{str(i)}.2 >&2")
 
         base.fail("curl 10.231.136.2 -sSf --connect-timeout 10")
@@ -110,6 +121,7 @@ in {
             )
 
     with subtest("Activate changes"):
+        base.succeed("machinectl stop dynamic2")
         act_output = base.succeed(
             "${change}/bin/switch-to-configuration test 2>&1 | tee /dev/stderr"
         ).split('\n')
@@ -128,6 +140,9 @@ in {
         assert "systemd-nspawn@reload.service" in units['reloading']
         assert "systemd-nspawn@reload.service" not in units['restarting']
 
+        assert "systemd-nspawn@dynamic2.service" not in units['reloading']
+        assert "systemd-nspawn@dynamic2.service" not in units['restarting']
+
         assert "systemd-nspawn@restart.service" in units['restarting']
         assert "systemd-nspawn@restart.service" not in units['reloading']
 
