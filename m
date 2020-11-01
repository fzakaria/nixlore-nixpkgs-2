From: "Symphorien Gibol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/systemd: add an option to declare services as mutually exclusive
Date: Sun, 01 Nov 2020 19:45:46 +0000
Message-ID: <102387.patch.0216cac58022@nixpkgs.nixlore.dev>
In-Reply-To: <102387@nixpkgs.nixlore.dev>
References: <102387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102387/commits/0216cac580220d3d81faf49312346167b30f81b3
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/systemd.nix | 39 ++++++++++++++++++-
 nixos/tests/systemd.nix               | 55 +++++++++++++++++++++++++++
 2 files changed, 92 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index 74d6957678f5..4967b8f7af95 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -834,6 +834,16 @@ in
       '';
     };
 
+    systemd.mutex = mkOption {
+      type = types.attrsOf (types.listOf (types.strMatching ".*\\.service"));
+      default = {};
+      example = { maintenance = [ "btrfs-balance.service" "btrfs-scrub.service" ]; };
+      description = ''
+        Specifies services which should not be started simultaneously by systemd.
+        Each attribute contains a list of mutually exclusive services. Attribute names are not significant.
+      '';
+    };
+
     systemd.watchdog.device = mkOption {
       type = types.nullOr types.path;
       default = null;
@@ -1071,8 +1081,33 @@ in
     ];
 
     systemd.units =
+      (let sortedMutex = map unique (map (sort builtins.lessThan) (attrValues cfg.mutex)); in
          mapAttrs' (n: v: nameValuePair "${n}.path"    (pathToUnit    n v)) cfg.paths
-      // mapAttrs' (n: v: nameValuePair "${n}.service" (serviceToUnit n v)) cfg.services
+         // mapAttrs' (n: v: nameValuePair "${n}.service" (serviceToUnit n (
+           let
+             containing = filter (elem "${n}.service") sortedMutex;
+             /* partition a list in before and after the pivot */
+             partition = pivot: list:
+              foldl' (acc: elt:
+                if acc.passed_pivot then
+                acc // { after = acc.after ++ [ elt ]; }
+                else if elt == pivot then
+                acc // { passed_pivot = true; }
+                else
+                acc // { before = acc.before ++ [ elt ]; }
+                ) { after = []; before = []; passed_pivot = false; } list;
+             when = map (partition "${n}.service") containing;
+             mutexBefore = concatMap (part: part.before) when;
+             mutexAfter = concatMap (part: part.after) when;
+           in
+           if containing == [] then v else
+           v // {
+             unitConfig = v.unitConfig // {
+               After = (v.unitConfig.After or "") + " " + (toString mutexAfter);
+               Before = (v.unitConfig.Before or "") + " " + (toString mutexBefore);
+             };
+           }
+           ))) cfg.services
       // mapAttrs' (n: v: nameValuePair "${n}.slice"   (sliceToUnit   n v)) cfg.slices
       // mapAttrs' (n: v: nameValuePair "${n}.socket"  (socketToUnit  n v)) cfg.sockets
       // mapAttrs' (n: v: nameValuePair "${n}.target"  (targetToUnit  n v)) cfg.targets
@@ -1082,7 +1117,7 @@ in
                        in nameValuePair "${n}.mount" (mountToUnit n v)) cfg.mounts)
       // listToAttrs (map
                    (v: let n = escapeSystemdPath v.where;
-                       in nameValuePair "${n}.automount" (automountToUnit n v)) cfg.automounts);
+                       in nameValuePair "${n}.automount" (automountToUnit n v)) cfg.automounts));
 
     systemd.user.units =
          mapAttrs' (n: v: nameValuePair "${n}.path"    (pathToUnit    n v)) cfg.user.paths
diff --git a/nixos/tests/systemd.nix b/nixos/tests/systemd.nix
index dfa16eecfad2..5823996db238 100644
--- a/nixos/tests/systemd.nix
+++ b/nixos/tests/systemd.nix
@@ -54,6 +54,56 @@ import ./make-test-python.nix ({ pkgs, ... }: {
       '';
     };
 
+    systemd.services.testservicemutex1 = {
+      description = "Test Service for mutex 1";
+      wantedBy = [ "multi-user.target" ];
+      serviceConfig.Type = "oneshot";
+      script = ''
+        touch /tmp/started1
+        for i in $(seq 1 10); do
+          [[ ! -e /tmp/started2 ]];
+          [[ ! -e /tmp/started3 ]];
+          sleep 1;
+        done
+        rm /tmp/started1
+        touch /tmp/success1
+      '';
+    };
+
+    systemd.services.testservicemutex2 = {
+      description = "Test Service for mutex 2";
+      wantedBy = [ "multi-user.target" ];
+      serviceConfig.Type = "oneshot";
+      script = ''
+        touch /tmp/started2
+        for i in $(seq 1 10); do
+          [[ ! -e /tmp/started1 ]];
+          [[ ! -e /tmp/started3 ]];
+          sleep 1;
+        done
+        rm /tmp/started2
+        touch /tmp/success2
+      '';
+    };
+
+    systemd.services.testservicemutex3 = {
+      description = "Test Service for mutex 3";
+      wantedBy = [ "multi-user.target" ];
+      serviceConfig.Type = "oneshot";
+      script = ''
+        touch /tmp/started3
+        for i in $(seq 1 10); do
+          [[ ! -e /tmp/started1 ]];
+          [[ ! -e /tmp/started2 ]];
+          sleep 1;
+        done
+        rm /tmp/started3
+        touch /tmp/success3
+      '';
+    };
+
+    systemd.mutex.test = map (i: "testservicemutex${toString i}.service") [ 1 2 3 ];
+
     systemd.watchdog = {
       device = "/dev/watchdog";
       runtimeTime = "30s";
@@ -70,6 +120,11 @@ import ./make-test-python.nix ({ pkgs, ... }: {
     # wait for user services
     machine.wait_for_unit("default.target", "alice")
 
+    with subtest("mutually exclusive services"):
+        machine.wait_until_succeeds("test -e /tmp/success1")
+        machine.wait_until_succeeds("test -e /tmp/success2")
+        machine.wait_until_succeeds("test -e /tmp/success3")
+
     # Regression test for https://github.com/NixOS/nixpkgs/issues/35415
     with subtest("configuration files are recognized by systemd"):
         machine.succeed("test -e /system_conf_read")
