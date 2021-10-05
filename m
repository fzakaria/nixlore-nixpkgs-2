From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 76/79] nixos/containers-next: fix bind-mounts of daemon-socket
Date: Tue, 05 Oct 2021 19:47:41 +0000
Message-ID: <140669.patch.5b8eb903a940@nixpkgs.nixlore.dev>
In-Reply-To: <140669@nixpkgs.nixlore.dev>
References: <140669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140669/commits/5b8eb903a9404820a330a6d9212b22c239bd3500
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 jobset.nix                                    |  2 +
 .../containers-next/default.nix               |  7 ++-
 nixos/tests/containers-next/daemon-mount.nix  | 46 +++++++++++++++++++
 nixos/tests/containers-next/default.nix       |  1 +
 4 files changed, 55 insertions(+), 1 deletion(-)
 create mode 100644 nixos/tests/containers-next/daemon-mount.nix

diff --git a/jobset.nix b/jobset.nix
index ae385119c1e4..4d092e3f66cd 100644
--- a/jobset.nix
+++ b/jobset.nix
@@ -14,6 +14,8 @@ in
     migration = release.tests.containers-next.migration;
     activation = release.tests.containers-next.config-activation;
     imperative = release.tests.containers-next.imperative;
+    nat = release.tests.containers-next.nat;
+    daemon-mount = release.tests.containers-next.daemon-mount;
     wireguard = release.tests.containers-next.wireguard;
   };
 }
diff --git a/nixos/modules/virtualisation/containers-next/default.nix b/nixos/modules/virtualisation/containers-next/default.nix
index 63245c326beb..148740aceb71 100644
--- a/nixos/modules/virtualisation/containers-next/default.nix
+++ b/nixos/modules/virtualisation/containers-next/default.nix
@@ -158,7 +158,10 @@ let
       filesConfig = mkMerge [
         { PrivateUsersChown = mkDefault "yes"; }
         (mkIf config.sharedNix {
-          BindReadOnly = [ "/nix/store" "/nix/var/nix/db" "/nix/var/nix/daemon-socket" ];
+          BindReadOnly = [ "/nix/store" ] ++ optional config.mountDaemonSocket "/nix/var/nix/db";
+        })
+        (mkIf (config.sharedNix && config.mountDaemonSocket) {
+          Bind = [ "/nix/var/nix/daemon-socket" ];
         })
       ];
       networkConfig = mkMerge [
@@ -220,6 +223,8 @@ in {
             '';
           };
 
+          mountDaemonSocket = mkEnableOption "daemon-socket in the container";
+
           timeoutStartSec = mkOption {
             type = types.str;
             default = "90s";
diff --git a/nixos/tests/containers-next/daemon-mount.nix b/nixos/tests/containers-next/daemon-mount.nix
new file mode 100644
index 000000000000..c6c20fd31322
--- /dev/null
+++ b/nixos/tests/containers-next/daemon-mount.nix
@@ -0,0 +1,46 @@
+import ../make-test-python.nix ({ pkgs, lib, ... }: {
+  name = "containers-next-daemon-mount";
+  meta.maintainers = with lib.maintainers; [ ma27 ];
+
+  nodes = {
+    machine = {
+      networking.useNetworkd = true;
+      nixos.containers.instances.container0 = {
+        network = {};
+        mountDaemonSocket = true;
+        system-config = { pkgs, ... }: {
+          environment.systemPackages = [
+            (pkgs.writeShellScriptBin "run-build" ''
+              set -ex
+              nix-build ${pkgs.writeText "test.nix" ''
+                builtins.derivation {
+                  name = "trivial";
+                  system = "${pkgs.stdenv.hostPlatform.system}";
+                  builder = "/bin/sh";
+                  allowSubstitutes = false;
+                  preferLocalBuild = true;
+                  args = ["-c" "echo success > $out; exit 0"];
+                }
+              ''}
+
+              test -f result
+              grep success result
+            '')
+          ];
+        };
+      };
+    };
+  };
+
+  testScript = ''
+    start_all()
+
+    machine.wait_for_unit("machines.target")
+
+    machine.succeed(
+      "systemd-run -M container0 --pty --quiet -- /bin/sh --login -c 'run-build'"
+    )
+
+    machine.shutdown()
+  '';
+})
diff --git a/nixos/tests/containers-next/default.nix b/nixos/tests/containers-next/default.nix
index 36982d420531..fd3285fe0710 100644
--- a/nixos/tests/containers-next/default.nix
+++ b/nixos/tests/containers-next/default.nix
@@ -6,6 +6,7 @@
 {
   basic = import ./basic.nix { inherit system pkgs; };
   config-activation = import ./config-activation.nix { inherit system pkgs; };
+  daemon-mount = import ./daemon-mount.nix { inherit system pkgs; };
   imperative = import ./imperative.nix { inherit system pkgs; };
   macvlan = import ./macvlan.nix { inherit system pkgs; };
   migration = import ./migration.nix { inherit system pkgs; };
