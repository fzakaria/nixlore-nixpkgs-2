From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/79] nixos/switch-to-configuration: Implement more generic decisions for config activations in containers
Date: Tue, 05 Oct 2021 19:46:34 +0000
Message-ID: <140669.patch.4738b8eb2237@nixpkgs.nixlore.dev>
In-Reply-To: <140669@nixpkgs.nixlore.dev>
References: <140669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140669/commits/4738b8eb2237e20f964bb4cc3422c9143ce90fa3
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, using `re{load,start}IfChanged` isn't the best decision for
containers because some containers have to be reloaded or restarted
depending on what has changed. For instance, a new bind-mount requires a
`machinectl reboot`, but a change in the NixOS config only needs a
`systemctl reload` (which runs `switch-to-configuration` inside the
container).

To model this, I decided to add four keywords and an option
`activation.strategy` to declarative containers:

* `strategy = "none"` means that the container will be entirely ignored
  by `switch-to-configuration`.

* `strategy = "restart"` will always `machinectl reboot` the container
  if a change was detected.

* `strategy = "reload"` will always `systemctl reload` the container if
  a change was detected.

* `strategy = "dynamic"` will check what has changed inside the
  container. If only the NixOS config inside the container has changed,
  a reload will be scheduled, otherwise a restart.

Always did a nearly full rewrite of the activation test to cover several
corner-cases and combination of such settings.
---
 .../activation/switch-to-configuration.pl     |  72 ++++++-
 nixos/modules/system/boot/systemd-nspawn.nix  |   2 +-
 .../virtualisation/containers-next.nix        |  22 +--
 nixos/tests/containers-config-activation.nix  | 185 +++++++++++-------
 4 files changed, 194 insertions(+), 87 deletions(-)

diff --git a/nixos/modules/system/activation/switch-to-configuration.pl b/nixos/modules/system/activation/switch-to-configuration.pl
index 5de5b9af51d0..f138b5d93b0c 100644
--- a/nixos/modules/system/activation/switch-to-configuration.pl
+++ b/nixos/modules/system/activation/switch-to-configuration.pl
@@ -129,6 +129,24 @@ sub parseKeyValues {
     }
 }
 
+sub parseNspawn {
+    my ($filename) = @_;
+    my $info = {};
+    parseKeyValuesArray($info, read_file($filename));
+    return $info;
+}
+
+sub parseKeyValuesArray {
+    my $info = shift;
+    foreach my $line (@_) {
+        $line =~ /^([^=]+)=(.*)$/ or next;
+        unless (exists $info->{$1}) {
+            $info->{$1} = ();
+        }
+        push @{$info->{$1}}, $2;
+    }
+}
+
 sub boolIsTrue {
     my ($s) = @_;
     return $s eq "yes" || $s eq "true";
@@ -214,7 +232,9 @@ sub handleModifiedUnit {
                     recordUnit($startListFile, $unit);
                 }
 
-                $unitsToStop->{$unit} = 1;
+                if (index($unit, "systemd-nspawn@") == -1) {
+                    $unitsToStop{$unit} = 1;
+                }
             }
         }
     }
@@ -234,6 +254,42 @@ $unitsToRestart{$_} = 1 foreach
 $unitsToReload{$_} = 1 foreach
     split('\n', read_file($reloadListFile, err_mode => 'quiet') // "");
 
+
+sub deepCmp {
+    my ($a, $b) = @_;
+    if (@$a != @$b) {
+        return 1;
+    }
+    foreach (my $i = 0; $i < @$a; $i++) {
+        if (@$a[$i] ne @$b[$i]) {
+            return 1;
+        }
+    }
+    return 0;
+}
+
+sub compareNspawnUnits {
+    my ($old, $new) = @_;
+    my $contentsOld = parseNspawn($old);
+    my $contentsNew = parseNspawn($new);
+
+    foreach (keys %$contentsOld) {
+        my $oldKey = $_;
+        foreach (keys %$contentsNew) {
+            my $newKey = $_;
+            next if $newKey ne $oldKey
+                or $newKey eq 'Parameters'
+                or $newKey eq 'X-ActivationStrategy';
+
+            if (deepCmp($contentsOld->{$oldKey}, $contentsNew->{$newKey}) != 0) {
+                return (1, $contentsNew->{'X-ActivationStrategy'}[0] // "dynamic");
+            }
+        }
+    }
+
+    return (0, $contentsNew->{'X-ActivationStrategy'}[0] // "dynamic");
+}
+
 my @currentNspawnUnits = glob("/etc/systemd/nspawn/*.nspawn");
 my @upcomingNspawnUnits = glob("$out/etc/systemd/nspawn/*.nspawn");
 foreach (@upcomingNspawnUnits) {
@@ -244,11 +300,13 @@ foreach (@upcomingNspawnUnits) {
     $orig =~ s/^$out//;
     if ($orig ~~ @currentNspawnUnits) {
         if (fingerprintUnit($_) ne fingerprintUnit($orig)) {
-            my $info = parseUnit("$out/etc/systemd/system/systemd-nspawn\@$unit.service");
-            if (($info->{'X-ReloadIfChanged'} // "false") eq "true") {
-                $unitsToReload{$unitName} = 1;
-            } elsif (($info->{'X-RestartIfChanged'} // "true") ne "false") {
-                $unitsToRestart{$unitName} = 1;
+            my ($eq, $strategy) = compareNspawnUnits($orig, $_);
+            if ($strategy ne "none") {
+                if ($strategy ne "restart" and ($eq == 0 or $strategy eq "reload")) {
+                    $unitsToReload{$unitName} = 1;
+                } elsif ($eq == 1) {
+                    $unitsToRestart{$unitName} = 1;
+                }
             }
         }
     } else {
@@ -257,7 +315,7 @@ foreach (@upcomingNspawnUnits) {
 }
 
 foreach (@currentNspawnUnits) {
-    unless ("$out$_" ~~ @upcomingNspawnUnits) {
+    unless (-f "$out$_") {
         my $unit = basename($_);
         $unit =~ s/\.nspawn//;
         my $unitName = "systemd-nspawn\@$unit.service";
diff --git a/nixos/modules/system/boot/systemd-nspawn.nix b/nixos/modules/system/boot/systemd-nspawn.nix
index 7360ee8e66af..f23e339e7424 100644
--- a/nixos/modules/system/boot/systemd-nspawn.nix
+++ b/nixos/modules/system/boot/systemd-nspawn.nix
@@ -16,7 +16,7 @@ let
       "LimitNOFILE" "LimitAS" "LimitNPROC" "LimitMEMLOCK" "LimitLOCKS"
       "LimitSIGPENDING" "LimitMSGQUEUE" "LimitNICE" "LimitRTPRIO" "LimitRTTIME"
       "OOMScoreAdjust" "CPUAffinity" "Hostname" "ResolvConf" "Timezone"
-      "LinkJournal" "Ephemeral"
+      "LinkJournal" "Ephemeral" "X-ActivationStrategy"
     ])
     (assertValueOneOf "Boot" boolValues)
     (assertValueOneOf "ProcessTwo" boolValues)
diff --git a/nixos/modules/virtualisation/containers-next.nix b/nixos/modules/virtualisation/containers-next.nix
index e8dc5f462c07..9ede788360dd 100644
--- a/nixos/modules/virtualisation/containers-next.nix
+++ b/nixos/modules/virtualisation/containers-next.nix
@@ -194,6 +194,7 @@ let
           Parameters = "${container.config.system.build.toplevel}/init";
           Ephemeral = yesNo config.ephemeral;
           KillSignal = "SIGRTMIN+3";
+          X-ActivationStrategy = config.activation.strategy;
         }
         (mkIf (!config.ephemeral) {
           LinkJournal = mkDefault "guest";
@@ -292,11 +293,15 @@ in {
 
           activation = {
             strategy = mkOption {
-              type = types.enum [ "none" "reload" "restart" ];
-              default = "none";
+              type = types.enum [ "none" "reload" "restart" "dynamic" ];
+              default = "dynamic";
               description = ''
                 Decide whether to <emphasis>restart</emphasis> or <emphasis>reload</emphasis>
                 the container during activation.
+
+                <literal>dynamic</literal> checks whether the <filename>.nspawn</filename>-unit
+                has changed (apart from the init-script) and if that's the case, it will be
+                rebooted, otherwise a restart will happen.
               '';
             };
 
@@ -478,12 +483,6 @@ in {
       services = listToAttrs (flip map (attrNames cfg) (container:
         let
           inherit (cfg.${container}) activation;
-          reloadProp =
-            if activation.strategy == "none"
-              then null
-            else if activation.strategy == "reload"
-              then "reloadIfChanged"
-            else "restartIfChanged";
         in nameValuePair "systemd-nspawn@${container}" {
           preStart = mkBefore ''
             mkdir -p /var/lib/machines/${container}/{etc,var}
@@ -493,15 +492,13 @@ in {
           partOf = [ "machines.target" ];
           before = [ "machines.target" ];
 
-          ${reloadProp} = true;
-
+          #unitConfig.RequiresMountsFor = "/var/lib/machines/${container}";
           serviceConfig = mkMerge [
             {
               # Inherit settings from `systemd-nspawn@.service`.
               # Workaround since settings from `systemd-nspawn@.service`-settings are not
               # picked up if an override exists and `systemd-nspawn@ldap` exists.
               RestartForceExitStatus = 133;
-              RequiresMountFor = "/var/lib/machines/${container}";
               Type = "notify";
               Delegate = "yes";
               TasksMax = 16384;
@@ -518,8 +515,9 @@ in {
                 "/dev/mapper/control rw"
                 "block-device-mapper rw"
               ];
+              X-ActivationStrategy = activation.strategy;
             }
-            (mkIf (activation.strategy == "reload") {
+            (mkIf (elem activation.strategy [ "reload" "dynamic" ]) {
               ExecReload = if activation.reloadScript != null
                 then "${activation.reloadScript}"
                 else "${pkgs.writeShellScriptBin "activate" ''
diff --git a/nixos/tests/containers-config-activation.nix b/nixos/tests/containers-config-activation.nix
index 3746202e97b5..7e9b5cfcad0c 100644
--- a/nixos/tests/containers-config-activation.nix
+++ b/nixos/tests/containers-config-activation.nix
@@ -1,93 +1,144 @@
-import ./make-test-python.nix ({ pkgs, lib, ... }: {
+import ./make-test-python.nix ({ pkgs, lib, ... }: let
+  instances.dynamic = {
+    activation.strategy = "dynamic";
+    network.v4.static.containerPool = [ "10.231.136.2/24" ];
+    network.v4.static.hostAddresses = [ "10.231.136.1/24" ];
+  };
+
+  instances.teststop = {
+    network.v4.static.containerPool = [ "10.231.137.2/24" ];
+    network.v4.static.hostAddresses = [ "10.231.137.1/24" ];
+  };
+
+  instances.restart = {
+    activation.strategy = "restart";
+    network.v4.static.containerPool = [ "10.231.138.2/24" ];
+    network.v4.static.hostAddresses = [ "10.231.138.1/24" ];
+  };
+
+  instances.reload = {
+    activation.strategy = "reload";
+    network.v4.static.containerPool = [ "10.231.139.2/24" ];
+    network.v4.static.hostAddresses = [ "10.231.139.1/24" ];
+  };
+
+  instances.none = {
+    activation.strategy = "none";
+    network.v4.static.containerPool = [ "10.231.140.2/24" ];
+    network.v4.static.hostAddresses = [ "10.231.140.1/24" ];
+  };
+
+  testvm = { ... }: {
+    systemd.services.systemd-networkd.environment.SYSTEMD_LOG_LEVEL = "debug";
+    networking = {
+      useDHCP = false;
+      useNetworkd = true;
+      interfaces.eth0.useDHCP = true;
+    };
+  };
+in {
   name = "container-tests";
   meta = with pkgs.stdenv.lib.maintainers; {
     maintainers = [ ma27 ];
   };
 
-  nodes = {
+  nodes = rec {
     base = { ... }: {
-      networking = {
-        useDHCP = false;
-        useNetworkd = true;
-        interfaces.eth0.useDHCP = true;
-      };
-      nixos.containers.instances.test = {
-        network.v4.static.containerPool = [ "10.231.136.2/24" ];
-        network.v4.static.hostAddresses = [ "10.231.136.1/24" ];
-        activation.strategy = "reload";
-      };
-      nixos.containers.instances.test2 = {
-        sharedNix = false;
-        network.v4.static.containerPool = [ "10.231.137.2/24" ];
-        network.v4.static.hostAddresses = [ "10.231.137.1/24" ];
-        activation.strategy = "restart";
-      };
+      imports = [ testvm ];
+      nixos.containers = { inherit instances; };
     };
-    configchange = { ... }: {
-      networking = {
-        useDHCP = false;
-        useNetworkd = true;
-        interfaces.eth0.useDHCP = true;
-      };
-      nixos.containers.instances.test = {
-        network.v4.static.containerPool = [ "10.231.136.2/24" ];
-        network.v4.static.hostAddresses = [ "10.231.136.1/24" ];
-        activation.strategy = "reload";
-        config = {
-          services.nginx = {
-            enable = true;
-            virtualHosts."localhost" = {
-              listen = [
-                { addr = "10.231.136.2"; port = 80; ssl = false; }
-              ];
+    configchange = { lib, pkgs, ... }: {
+      imports = [ testvm ];
+      nixos.containers.instances = lib.mkMerge [
+        (lib.filterAttrs (name: lib.const (name != "teststop")) instances)
+        {
+          dynamic.config = {
+            services.nginx = {
+              enable = true;
+              virtualHosts."localhost" = {
+                listen = [
+                  { addr = "10.231.136.2"; port = 80; ssl = false; }
+                ];
+              };
             };
+            networking.firewall.allowedTCPPorts = [ 80 ];
           };
-          networking.firewall.allowedTCPPorts = [ 80 ];
-        };
-      };
-      nixos.containers.instances.test2 = {
-        sharedNix = false;
-        network.v4.static.containerPool = [ "10.231.137.2/24" ];
-        network.v4.static.hostAddresses = [ "10.231.137.1/24" ];
-        activation.strategy = "restart";
-        config = { pkgs, ... }: {
-          environment.systemPackages = with pkgs; [ hello ];
-        };
-      };
+        }
+      ];
+
+      systemd.nspawn.restart.filesConfig.BindReadOnly = [ "/etc:/tmp" ];
+      systemd.nspawn.reload.filesConfig.BindReadOnly = [ "/etc:/tmp" ];
+    };
+    configchange2 = {
+      # TODO: dynamic, new container, network changes
+      imports = [ configchange ];
     };
   };
+  skipLint = true;
 
   testScript = { nodes, ... }: let
     change = nodes.configchange.config.system.build.toplevel;
   in ''
     base.start()
     base.wait_for_unit("network.target")
-    assert "test" in base.succeed("machinectl")
-    base.wait_until_succeeds("ping -c3 10.231.136.1 >&2")
-    base.wait_until_succeeds("ping -c3 10.231.136.2 >&2")
-    base.wait_until_succeeds("ping -c3 10.231.137.2 >&2")
+    base.wait_for_unit("machines.target")
+
+    with subtest("Initial state"):
+        available = base.succeed("machinectl")
+        for i in ['dynamic', 'teststop', 'restart', 'reload']:
+            assert i in available, f"Expected machine {i} in `machinectl output!"
+
+        for i in range(136, 141):
+            base.wait_until_succeeds(f"ping -c3 10.231.{str(i)}.2 >&2")
+
+        base.fail("curl 10.231.136.2 -sSf --connect-timeout 10")
+
+        for m in ['reload', 'restart']:
+            base.fail(
+                f"systemd-run -M {m} --pty --quiet -- /bin/sh --login -c 'test -e /tmp/systemd'"
+            )
+
+    with subtest("Activate changes"):
+        act_output = base.succeed(
+            "${change}/bin/switch-to-configuration test 2>&1 | tee /dev/stderr"
+        ).split('\n')
+
+        units = {}
+        for state in ['stopping', 'starting', 'restarting', 'reloading']:
+            units[state] = []
+            outline = f"{state} the following units: "
+            for line in act_output:
+                if line.startswith(outline):
+                    units[state] = line.replace(outline, "").split(', ')
+                    break
+
+        print(units)
+        assert "systemd-nspawn@reload.service" in units['reloading']
+        assert "systemd-nspawn@reload.service" not in units['restarting']
 
-    base.fail("curl 10.231.136.2 -sSf --connect-timeout 10")
+        assert "systemd-nspawn@restart.service" in units['restarting']
+        assert "systemd-nspawn@restart.service" not in units['reloading']
 
-    out = base.succeed(
-        "${change}/bin/switch-to-configuration test 2>&1 | tee /dev/stderr"
-    )
+        assert "systemd-nspawn@dynamic.service" in units['reloading']
+        assert "systemd-nspawn@dynamic.service" not in units['restarting']
 
-    assert "reloading the following units: systemd-nspawn@test.service" in out
-    assert (
-        "restarting the following units: systemd-nspawn@test.service, systemd-nspawn@test2.service"
-        not in out
-    )
+        assert "systemd-nspawn@reload.service" not in units['starting']
+        assert "systemd-nspawn@restart.service" not in units['starting']
+        assert "systemd-nspawn@teststop.service" in units['stopping']
+        assert "systemd-nspawn@none.service" not in act_output
 
-    base.wait_until_succeeds("ping -c3 10.231.136.2 >&2")
-    base.wait_until_succeeds("ping -c3 10.231.137.2 >&2")
-    base.execute("curl 10.231.136.2 -sSf --connect-timeout 10 | grep 'Welcome to nginx'")
+    with subtest("Check for successful activation"):
+        base.wait_until_succeeds("curl 10.231.136.2 -sSf --connect-timeout 10")
+        base.fail("ping -c3 10.231.137.2 -c3")
 
-    base.succeed("systemd-run -M test2 --pty --quiet -- /bin/sh --login -c 'hello'")
+        base.succeed(
+            f"systemd-run -M restart --pty --quiet -- /bin/sh --login -c 'test -e /tmp/systemd'"
+        )
 
-    base.execute("machinectl poweroff test")
-    base.execute("machinectl poweroff test2")
-    base.sleep(3)
+        # A reload is forced for this machine, but a reload doesn't refresh bind mounts.
+        base.fail(
+            f"systemd-run -M reload --pty --quiet -- /bin/sh --login -c 'test -e /tmp/systemd'"
+        )
 
     base.shutdown()
   '';
