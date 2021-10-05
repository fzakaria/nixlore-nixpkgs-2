From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/79] nixos/containers-next: add read-only `nixos.containers.rendered` option
Date: Tue, 05 Oct 2021 19:46:35 +0000
Message-ID: <140669.patch.e33228f24631@nixpkgs.nixlore.dev>
In-Reply-To: <140669@nixpkgs.nixlore.dev>
References: <140669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140669/commits/e33228f246310e5868a7b14afa56d7d88f958a55
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This option is an attr-set that maps containers to their NixOS
configuration since `nixos.containers.instances` directly transforms the
config to a NixOS derivation. Also, the raw `nixos.containers.instances`
isn't really usable since it usually contains a list of chunks that are
evaluated by the module-system.

This is actually useful to introspect the configuration just as it's
done with e.g. `resources.machines`[1] in nixops. For instance, I'm
configuring my Prometheus scraping targets like this by gathering all active
exporters in my machines and their containers:

    { config, lib, ... }: with lib;
    let
      containers = flip mapAttrsToList machine.nixos.containers.rendered (const (x: x.config));
    in
      flip concatMap (attrValues containers)
        (c: flip concatMap (attrValues c.services.prometheus.exporters)
          (exporter:
            (optional exporter.enable "${config.networking.fqdn}:${toString exporter.port}")))

[1] https://nixos.mayflower.consulting/blog/2018/10/26/nixops-machine-configs/
---
 .../virtualisation/containers-next.nix        | 11 ++++++++
 nixos/tests/containers-config-activation.nix  | 27 ++++++++++++++++++-
 nixos/tests/containers-next.nix               |  1 -
 3 files changed, 37 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/virtualisation/containers-next.nix b/nixos/modules/virtualisation/containers-next.nix
index 9ede788360dd..f9c4fb231682 100644
--- a/nixos/modules/virtualisation/containers-next.nix
+++ b/nixos/modules/virtualisation/containers-next.nix
@@ -249,6 +249,15 @@ in {
       '';
     };
 
+    rendered = mkOption {
+      type = types.attrsOf (types.attrsOf types.unspecified);
+      readOnly = true;
+      description = ''
+        Fully rendered configuration of each container. Helpful to introspect the config
+        from outside.
+      '';
+    };
+
     instances = mkOption {
       default = {};
       type = types.attrsOf (types.submodule {
@@ -450,6 +459,8 @@ in {
       inherit (radvd) config enable;
     };
 
+    nixos.containers.rendered = mapAttrs (const (x: x.container)) images;
+
     systemd = {
       network.networks = mkMerge
         ((flip mapAttrsToList cfg (name: config: optionalAttrs (config.network != null && config.zone == null) {
diff --git a/nixos/tests/containers-config-activation.nix b/nixos/tests/containers-config-activation.nix
index 7e9b5cfcad0c..7f8d19ed24b1 100644
--- a/nixos/tests/containers-config-activation.nix
+++ b/nixos/tests/containers-config-activation.nix
@@ -70,14 +70,25 @@ in {
       systemd.nspawn.reload.filesConfig.BindReadOnly = [ "/etc:/tmp" ];
     };
     configchange2 = {
-      # TODO: dynamic, new container, network changes
       imports = [ configchange ];
+      systemd.nspawn.dynamic.filesConfig.BindReadOnly = [ "/etc:/tmp" ];
+      nixos.containers.instances = {
+        new = {
+          network.v4.static.containerPool = [ "10.231.150.2/24" ];
+          network.v4.static.hostAddresses = [ "10.231.150.1/24" ];
+        };
+        restart = {
+          network.v4.static.containerPool = [ "10.231.151.2/24" ];
+          network.v4.static.hostAddresses = [ "10.231.151.1/24" ];
+        };
+      };
     };
   };
   skipLint = true;
 
   testScript = { nodes, ... }: let
     change = nodes.configchange.config.system.build.toplevel;
+    change2 = nodes.configchange2.config.system.build.toplevel;
   in ''
     base.start()
     base.wait_for_unit("network.target")
@@ -131,6 +142,7 @@ in {
         base.wait_until_succeeds("curl 10.231.136.2 -sSf --connect-timeout 10")
         base.fail("ping -c3 10.231.137.2 -c3")
 
+        base.wait_until_succeeds("ping -c3 10.231.138.2 >&2")
         base.succeed(
             f"systemd-run -M restart --pty --quiet -- /bin/sh --login -c 'test -e /tmp/systemd'"
         )
@@ -140,6 +152,19 @@ in {
             f"systemd-run -M reload --pty --quiet -- /bin/sh --login -c 'test -e /tmp/systemd'"
         )
 
+    with subtest("More changes"):
+        base.succeed(
+            "${change2}/bin/switch-to-configuration test 2>&1 | tee /dev/stderr"
+        )
+
+        base.wait_until_succeeds(f"ping -c3 10.231.136.2 >&2")
+
+        base.succeed(
+            f"systemd-run -M dynamic --pty --quiet -- /bin/sh --login -c 'test -e /tmp/systemd'"
+        )
+
+        base.wait_until_succeeds("ping -c3 10.231.150.2 >&2")
+
     base.shutdown()
   '';
 })
diff --git a/nixos/tests/containers-next.nix b/nixos/tests/containers-next.nix
index 20f9f09648a7..adc99b6a7dfa 100644
--- a/nixos/tests/containers-next.nix
+++ b/nixos/tests/containers-next.nix
@@ -283,7 +283,6 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
 
     with subtest("machinectl reboot"):
         server.succeed("machinectl reboot container0")
-        server.wait_until_fails("ping -4 container0 -c3 >&2")
         server.wait_until_succeeds("ping -4 container0 -c3 >&2")
 
     with subtest("Dynamic networking"):
