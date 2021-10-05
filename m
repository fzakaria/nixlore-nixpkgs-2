From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/79] nixos/switch-to-configuration: import old config activation changes
Date: Tue, 05 Oct 2021 19:46:32 +0000
Message-ID: <140669.patch.3199c8ff7061@nixpkgs.nixlore.dev>
In-Reply-To: <140669@nixpkgs.nixlore.dev>
References: <140669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140669/commits/3199c8ff7061f53d497bc2321b08e8757c870a82
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is basically what I tried in #84608 at first - being able to reload
or restart a container based on the NixOS-specific
`re{load,start}IfChanged` options for systemd units, but with a few
differences:

* I switched back to using `nsenter(1)` from util-linux for the same
  rationale as in ebb6e385eac53f74963c95ac25cc22b16d161177: without
  this, the activation would hang until a timeout is exceeded if the
  service-manager inside the container is reloaded.

* I also disabled `systemd-networkd-wait-online.service` inside the
  container because it'd also hang even if the interfaces are configured
  properly. We should investigate how to fix it / if it was already
  fixed at some point.

Also implemented a small test to ensure that a config-activation works
fine, even with networking.
---
 .../activation/switch-to-configuration.pl     | 32 +++++++
 .../virtualisation/containers-next.nix        | 59 +++++++++++-
 nixos/tests/containers-config-activation.nix  | 94 +++++++++++++++++++
 3 files changed, 184 insertions(+), 1 deletion(-)
 create mode 100644 nixos/tests/containers-config-activation.nix

diff --git a/nixos/modules/system/activation/switch-to-configuration.pl b/nixos/modules/system/activation/switch-to-configuration.pl
index 3fbab8b94c93..5de5b9af51d0 100644
--- a/nixos/modules/system/activation/switch-to-configuration.pl
+++ b/nixos/modules/system/activation/switch-to-configuration.pl
@@ -8,6 +8,7 @@ use File::Slurp;
 use Net::DBus;
 use Sys::Syslog qw(:standard :macros);
 use Cwd 'abs_path';
+use experimental 'smartmatch';
 
 my $out = "@out@";
 
@@ -233,6 +234,37 @@ $unitsToRestart{$_} = 1 foreach
 $unitsToReload{$_} = 1 foreach
     split('\n', read_file($reloadListFile, err_mode => 'quiet') // "");
 
+my @currentNspawnUnits = glob("/etc/systemd/nspawn/*.nspawn");
+my @upcomingNspawnUnits = glob("$out/etc/systemd/nspawn/*.nspawn");
+foreach (@upcomingNspawnUnits) {
+    my $unit = basename($_);
+    $unit =~ s/\.nspawn//;
+    my $unitName = "systemd-nspawn\@$unit.service";
+    my $orig = $_;
+    $orig =~ s/^$out//;
+    if ($orig ~~ @currentNspawnUnits) {
+        if (fingerprintUnit($_) ne fingerprintUnit($orig)) {
+            my $info = parseUnit("$out/etc/systemd/system/systemd-nspawn\@$unit.service");
+            if (($info->{'X-ReloadIfChanged'} // "false") eq "true") {
+                $unitsToReload{$unitName} = 1;
+            } elsif (($info->{'X-RestartIfChanged'} // "true") ne "false") {
+                $unitsToRestart{$unitName} = 1;
+            }
+        }
+    } else {
+        $unitsToStart{$unitName} = 1;
+    }
+}
+
+foreach (@currentNspawnUnits) {
+    unless ("$out$_" ~~ @upcomingNspawnUnits) {
+        my $unit = basename($_);
+        $unit =~ s/\.nspawn//;
+        my $unitName = "systemd-nspawn\@$unit.service";
+        $unitsToStop{$unitName} = 1;
+    }
+}
+
 my $activePrev = getActiveUnits;
 while (my ($unit, $state) = each %{$activePrev}) {
     my $baseUnit = $unit;
diff --git a/nixos/modules/virtualisation/containers-next.nix b/nixos/modules/virtualisation/containers-next.nix
index 97f03f52116c..a371686b92ab 100644
--- a/nixos/modules/virtualisation/containers-next.nix
+++ b/nixos/modules/virtualisation/containers-next.nix
@@ -150,6 +150,17 @@ let
               useDHCP = false;
               useNetworkd = true;
             };
+            # FIXME get rid of this hack!
+            # On a test-system I experienced that this service was hanging for no reason.
+            # After a config-activation in ExecReload which affected larger parts of the OS in the
+            # container, `nixops` waited until the timeout was reached. However, the networkd
+            # was routable and the `host0` interface reached the state `configured`. Hence I'd guess
+            # that this is a networkd bug that requires investigation. Until then, I'll leave
+            # this as-is.
+            systemd.services.systemd-networkd-wait-online.serviceConfig.ExecStart = lib.mkForce [
+              ""
+              "/run/current-system/sw/bin/true"
+            ];
             systemd.network.networks."20-host0" = {
               matchConfig = {
                 Virtualization = "container";
@@ -279,6 +290,25 @@ in {
             '';
           };
 
+          activation = {
+            strategy = mkOption {
+              type = types.enum [ "none" "reload" "restart" ];
+              default = "none";
+              description = ''
+                Decide whether to <emphasis>restart</emphasis> or <emphasis>reload</emphasis>
+                the container during activation.
+              '';
+            };
+
+            reloadScript = mkOption {
+              default = null;
+              type = types.nullOr types.path;
+              description = ''
+                Script to run when a container is supposed to be reloaded.
+              '';
+            };
+          };
+
           network = mkOption {
             type = types.nullOr (types.submodule {
               options = recUpdate3
@@ -402,6 +432,13 @@ in {
           container `${n}' already uses zone `${inst.zone}'!
         '';
       }
+      { assertion = !inst.sharedNix -> inst.activation.strategy != "reload";
+        message = ''
+          Cannot reload a container with `sharedNix' disabled! As soon as the
+          `BindReadOnly='-options change, a config activation can't be done without a reboot
+          (affected: ${n})!
+        '';
+      }
     ]));
 
     services.radvd = {
@@ -439,11 +476,31 @@ in {
       nspawn = mapAttrs (const mkContainer) images;
       targets.machines.wants = map (x: "systemd-nspawn@${x}.service") (attrNames cfg);
       services = listToAttrs (flip map (attrNames cfg) (container:
-        nameValuePair "systemd-nspawn@${container}" {
+        let
+          inherit (cfg.${container}) activation;
+          reloadProp =
+            if activation.strategy == "none"
+              then null
+            else if activation.strategy == "reload"
+              then "reloadIfChanged"
+            else "restartIfChanged";
+        in nameValuePair "systemd-nspawn@${container}" {
           preStart = mkBefore ''
             mkdir -p /var/lib/machines/${container}/{etc,var}
             touch /var/lib/machines/${container}/etc/{os-release,machine-id} || true
           '';
+
+          ${reloadProp} = true;
+
+          serviceConfig = mkIf (activation.strategy == "reload") {
+            ExecReload = if activation.reloadScript != null
+              then "${activation.reloadScript}"
+              else "${pkgs.writeShellScriptBin "activate" ''
+                pid=$(machinectl show ${container} --value --property Leader)
+                ${pkgs.utillinux}/bin/nsenter -t "$pid" -m -u -i -n -p \
+                  -- ${images.${container}.container.config.system.build.toplevel}/bin/switch-to-configuration test
+              ''}/bin/activate";
+          };
         }
       ));
     };
diff --git a/nixos/tests/containers-config-activation.nix b/nixos/tests/containers-config-activation.nix
new file mode 100644
index 000000000000..3746202e97b5
--- /dev/null
+++ b/nixos/tests/containers-config-activation.nix
@@ -0,0 +1,94 @@
+import ./make-test-python.nix ({ pkgs, lib, ... }: {
+  name = "container-tests";
+  meta = with pkgs.stdenv.lib.maintainers; {
+    maintainers = [ ma27 ];
+  };
+
+  nodes = {
+    base = { ... }: {
+      networking = {
+        useDHCP = false;
+        useNetworkd = true;
+        interfaces.eth0.useDHCP = true;
+      };
+      nixos.containers.instances.test = {
+        network.v4.static.containerPool = [ "10.231.136.2/24" ];
+        network.v4.static.hostAddresses = [ "10.231.136.1/24" ];
+        activation.strategy = "reload";
+      };
+      nixos.containers.instances.test2 = {
+        sharedNix = false;
+        network.v4.static.containerPool = [ "10.231.137.2/24" ];
+        network.v4.static.hostAddresses = [ "10.231.137.1/24" ];
+        activation.strategy = "restart";
+      };
+    };
+    configchange = { ... }: {
+      networking = {
+        useDHCP = false;
+        useNetworkd = true;
+        interfaces.eth0.useDHCP = true;
+      };
+      nixos.containers.instances.test = {
+        network.v4.static.containerPool = [ "10.231.136.2/24" ];
+        network.v4.static.hostAddresses = [ "10.231.136.1/24" ];
+        activation.strategy = "reload";
+        config = {
+          services.nginx = {
+            enable = true;
+            virtualHosts."localhost" = {
+              listen = [
+                { addr = "10.231.136.2"; port = 80; ssl = false; }
+              ];
+            };
+          };
+          networking.firewall.allowedTCPPorts = [ 80 ];
+        };
+      };
+      nixos.containers.instances.test2 = {
+        sharedNix = false;
+        network.v4.static.containerPool = [ "10.231.137.2/24" ];
+        network.v4.static.hostAddresses = [ "10.231.137.1/24" ];
+        activation.strategy = "restart";
+        config = { pkgs, ... }: {
+          environment.systemPackages = with pkgs; [ hello ];
+        };
+      };
+    };
+  };
+
+  testScript = { nodes, ... }: let
+    change = nodes.configchange.config.system.build.toplevel;
+  in ''
+    base.start()
+    base.wait_for_unit("network.target")
+    assert "test" in base.succeed("machinectl")
+    base.wait_until_succeeds("ping -c3 10.231.136.1 >&2")
+    base.wait_until_succeeds("ping -c3 10.231.136.2 >&2")
+    base.wait_until_succeeds("ping -c3 10.231.137.2 >&2")
+
+    base.fail("curl 10.231.136.2 -sSf --connect-timeout 10")
+
+    out = base.succeed(
+        "${change}/bin/switch-to-configuration test 2>&1 | tee /dev/stderr"
+    )
+
+    assert "reloading the following units: systemd-nspawn@test.service" in out
+    assert (
+        "restarting the following units: systemd-nspawn@test.service, systemd-nspawn@test2.service"
+        not in out
+    )
+
+    base.wait_until_succeeds("ping -c3 10.231.136.2 >&2")
+    base.wait_until_succeeds("ping -c3 10.231.137.2 >&2")
+    base.execute("curl 10.231.136.2 -sSf --connect-timeout 10 | grep 'Welcome to nginx'")
+
+    base.succeed("systemd-run -M test2 --pty --quiet -- /bin/sh --login -c 'hello'")
+
+    base.execute("machinectl poweroff test")
+    base.execute("machinectl poweroff test2")
+    base.sleep(3)
+
+    base.shutdown()
+  '';
+})
