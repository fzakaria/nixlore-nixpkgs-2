From: "teto" <886074+teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] services.nix-daemon: refactor buildMachines generations
Date: Mon, 05 Sep 2022 10:57:08 +0000
Message-ID: <189837.patch.4d08f429b868@nixpkgs.nixlore.dev>
In-Reply-To: <189837@nixpkgs.nixlore.dev>
References: <189837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189837/commits/4d08f429b868816b986f10bde609a27167ce2367
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like to specify my builders on the go, in my shell.
What I do is I export the nix builders in my shell:
export NIX_BUILDER1="xxxxx"
export NIX_BUILDER2="yyyyy"

then one can choose how to build on CLI, e.g.,  `nix-build --option builders "$NIX_BUILDER1" -j0`

This aims at helping generating those nix builder strings outside of the
nixpkgs context.

Co-authored-by: Robert Hensing <roberth@users.noreply.github.com>
---
 lib/tests/nix-daemon.nix                    |  52 ++++++
 nixos/modules/config/nix-remote-build.nix   | 185 +-------------------
 nixos/modules/config/nix-remote-builder.nix | 182 +++++++++++++++++++
 3 files changed, 240 insertions(+), 179 deletions(-)
 create mode 100644 lib/tests/nix-daemon.nix
 create mode 100644 nixos/modules/config/nix-remote-builder.nix

diff --git a/lib/tests/nix-daemon.nix b/lib/tests/nix-daemon.nix
new file mode 100644
index 000000000000..458c687e2e09
--- /dev/null
+++ b/lib/tests/nix-daemon.nix
@@ -0,0 +1,52 @@
+# to run these tests:
+# nix-instantiate --eval --strict lib/tests/nix-daemon.nix
+let
+  lib = import ../default.nix;
+
+  buildMachine1 = {
+    hostName = "localhost";
+    sshKey = "/home/groot/.ssh/id_rsa";
+    system = "x86_64-linux";
+    maxJobs = 2;
+    speedFactor = 2;
+    supportedFeatures = [
+      "big-parallel"
+      "kvm"
+    ];
+  };
+
+  nixConfModule =
+    { config, ... }:
+    {
+      buildMachine = buildMachine1;
+    };
+
+  finalConfig =
+    (lib.modules.evalModules {
+      modules = [
+        nixConfModule
+        (
+          { config, ... }:
+          {
+            options = {
+              buildMachine = lib.mkOption {
+                description = lib.mdDoc ''PlaceHolder'';
+                type = lib.types.submoduleWith {
+                  modules = [ ../../nixos/modules/config/nix-remote-builder.nix ];
+                  specialArgs = {
+                    nixVersion = "2.32";
+                  };
+                };
+              };
+            };
+          }
+        )
+      ];
+    }).config;
+in
+lib.runTests {
+  testNixRemoteBuilderUri = {
+    expr = finalConfig.buildMachine.rendered;
+    expected = "ssh://localhost x86_64-linux /home/groot/.ssh/id_rsa 2 2 big-parallel,kvm - -";
+  };
+}
diff --git a/nixos/modules/config/nix-remote-build.nix b/nixos/modules/config/nix-remote-build.nix
index 928ed0c2c9b6..c2f8dd0651fe 100644
--- a/nixos/modules/config/nix-remote-build.nix
+++ b/nixos/modules/config/nix-remote-build.nix
@@ -10,197 +10,24 @@
 let
   inherit (lib)
     any
-    concatMapStrings
     concatStringsSep
     filter
-    getVersion
     mkIf
-    mkMerge
     mkOption
-    optional
-    optionalString
     types
-    versionAtLeast
     ;
 
   cfg = config.nix;
-
-  nixPackage = cfg.package.out;
-
-  isNixAtLeast = versionAtLeast (getVersion nixPackage);
-
-  buildMachinesText = concatMapStrings (
-    machine:
-    (concatStringsSep " " (
-      [
-        "${optionalString (machine.protocol != null) "${machine.protocol}://"}${
-          optionalString (machine.sshUser != null) "${machine.sshUser}@"
-        }${machine.hostName}"
-        (
-          if machine.system != null then
-            machine.system
-          else if machine.systems != [ ] then
-            concatStringsSep "," machine.systems
-          else
-            "-"
-        )
-        (if machine.sshKey != null then machine.sshKey else "-")
-        (toString machine.maxJobs)
-        (toString machine.speedFactor)
-        (
-          let
-            res = (machine.supportedFeatures ++ machine.mandatoryFeatures);
-          in
-          if (res == [ ]) then "-" else (concatStringsSep "," res)
-        )
-        (
-          let
-            res = machine.mandatoryFeatures;
-          in
-          if (res == [ ]) then "-" else (concatStringsSep "," machine.mandatoryFeatures)
-        )
-      ]
-      ++ optional (isNixAtLeast "2.4pre") (
-        if machine.publicHostKey != null then machine.publicHostKey else "-"
-      )
-    ))
-    + "\n"
-  ) cfg.buildMachines;
-
 in
 {
   options = {
     nix = {
       buildMachines = mkOption {
-        type = types.listOf (
-          types.submodule {
-            options = {
-              hostName = mkOption {
-                type = types.str;
-                example = "nixbuilder.example.org";
-                description = ''
-                  The hostname of the build machine.
-                '';
-              };
-              protocol = mkOption {
-                type = types.enum [
-                  null
-                  "ssh"
-                  "ssh-ng"
-                ];
-                default = "ssh";
-                example = "ssh-ng";
-                description = ''
-                  The protocol used for communicating with the build machine.
-                  Use `ssh-ng` if your remote builder and your
-                  local Nix version support that improved protocol.
-
-                  Use `null` when trying to change the special localhost builder
-                  without a protocol which is for example used by hydra.
-                '';
-              };
-              system = mkOption {
-                type = types.nullOr types.str;
-                default = null;
-                example = "x86_64-linux";
-                description = ''
-                  The system type the build machine can execute derivations on.
-                  Either this attribute or {var}`systems` must be
-                  present, where {var}`system` takes precedence if
-                  both are set.
-                '';
-              };
-              systems = mkOption {
-                type = types.listOf types.str;
-                default = [ ];
-                example = [
-                  "x86_64-linux"
-                  "aarch64-linux"
-                ];
-                description = ''
-                  The system types the build machine can execute derivations on.
-                  Either this attribute or {var}`system` must be
-                  present, where {var}`system` takes precedence if
-                  both are set.
-                '';
-              };
-              sshUser = mkOption {
-                type = types.nullOr types.str;
-                default = null;
-                example = "builder";
-                description = ''
-                  The username to log in as on the remote host. This user must be
-                  able to log in and run nix commands non-interactively. It must
-                  also be privileged to build derivations, so must be included in
-                  {option}`nix.settings.trusted-users`.
-                '';
-              };
-              sshKey = mkOption {
-                type = types.nullOr types.str;
-                default = null;
-                example = "/root/.ssh/id_buildhost_builduser";
-                description = ''
-                  The path to the SSH private key with which to authenticate on
-                  the build machine. The private key must not have a passphrase.
-                  If null, the building user (root on NixOS machines) must have an
-                  appropriate ssh configuration to log in non-interactively.
-
-                  Note that for security reasons, this path must point to a file
-                  in the local filesystem, *not* to the nix store.
-                '';
-              };
-              maxJobs = mkOption {
-                type = types.int;
-                default = 1;
-                description = ''
-                  The number of concurrent jobs the build machine supports. The
-                  build machine will enforce its own limits, but this allows hydra
-                  to schedule better since there is no work-stealing between build
-                  machines.
-                '';
-              };
-              speedFactor = mkOption {
-                type = types.int;
-                default = 1;
-                description = ''
-                  The relative speed of this builder. This is an arbitrary integer
-                  that indicates the speed of this builder, relative to other
-                  builders. Higher is faster.
-                '';
-              };
-              mandatoryFeatures = mkOption {
-                type = types.listOf types.str;
-                default = [ ];
-                example = [ "big-parallel" ];
-                description = ''
-                  A list of features mandatory for this builder. The builder will
-                  be ignored for derivations that don't require all features in
-                  this list. All mandatory features are automatically included in
-                  {var}`supportedFeatures`.
-                '';
-              };
-              supportedFeatures = mkOption {
-                type = types.listOf types.str;
-                default = [ ];
-                example = [
-                  "kvm"
-                  "big-parallel"
-                ];
-                description = ''
-                  A list of features supported by this builder. The builder will
-                  be ignored for derivations that require features not in this
-                  list.
-                '';
-              };
-              publicHostKey = mkOption {
-                type = types.nullOr types.str;
-                default = null;
-                description = ''
-                  The (base64-encoded) public host key of this builder. The field
-                  is calculated via {command}`base64 -w0 /etc/ssh/ssh_host_type_key.pub`.
-                  If null, SSH will use its regular known-hosts file when connecting.
-                '';
-              };
+        type = lib.types.listOf (
+          lib.types.submoduleWith {
+            modules = [ ./nix-remote-builder.nix ];
+            specialArgs = {
+              nixVersion = lib.getVersion cfg.package;
             };
           }
         );
@@ -247,7 +74,7 @@ in
 
     # List of machines for distributed Nix builds
     environment.etc."nix/machines" = mkIf (cfg.buildMachines != [ ]) {
-      text = buildMachinesText;
+      text = lib.concatMapStringsSep "\n" (bm: bm.rendered) cfg.buildMachines;
     };
 
     # Legacy configuration conversion.
diff --git a/nixos/modules/config/nix-remote-builder.nix b/nixos/modules/config/nix-remote-builder.nix
new file mode 100644
index 000000000000..a311e2932c4d
--- /dev/null
+++ b/nixos/modules/config/nix-remote-builder.nix
@@ -0,0 +1,182 @@
+{
+  config,
+  lib,
+  nixVersion,
+  ...
+}:
+with lib;
+let
+  isNixAtLeast = lib.versionAtLeast nixVersion;
+
+  mkRemoteBuilderDesc =
+    machine:
+    concatStringsSep " " (
+      [
+        "${optionalString (machine.protocol != null) "${machine.protocol}://"}${
+          optionalString (machine.sshUser != null) "${machine.sshUser}@"
+        }${machine.hostName}"
+        (
+          if machine.system != null then
+            machine.system
+          else if machine.systems != [ ] then
+            concatStringsSep "," machine.systems
+          else
+            "-"
+        )
+        (if machine.sshKey != null then machine.sshKey else "-")
+        (toString machine.maxJobs)
+        (toString machine.speedFactor)
+        (
+          let
+            res = (machine.supportedFeatures ++ machine.mandatoryFeatures);
+          in
+          if (res == [ ]) then "-" else (concatStringsSep "," res)
+        )
+        (
+          let
+            res = machine.mandatoryFeatures;
+          in
+          if (res == [ ]) then "-" else (concatStringsSep "," machine.mandatoryFeatures)
+        )
+      ]
+      ++ optional (isNixAtLeast "2.4pre") (
+        if machine.publicHostKey != null then machine.publicHostKey else "-"
+      )
+    );
+in
+{
+  options = {
+    hostName = lib.mkOption {
+      type = types.str;
+      example = "nixbuilder.example.org";
+      description = ''
+        The hostname of the build machine.
+      '';
+    };
+    protocol = lib.mkOption {
+      type = types.enum [
+        null
+        "ssh"
+        "ssh-ng"
+      ];
+      default = "ssh";
+      example = "ssh-ng";
+      description = ''
+        The protocol used for communicating with the build machine.
+        Use `ssh-ng` if your remote builder and your
+        local Nix version support that improved protocol.
+
+        Use `null` when trying to change the special localhost builder
+        without a protocol which is for example used by hydra.
+      '';
+    };
+    system = lib.mkOption {
+      type = types.nullOr types.str;
+      default = null;
+      example = "x86_64-linux";
+      description = ''
+        The system type the build machine can execute derivations on.
+        Either this attribute or {var}`systems` must be
+        present, where {var}`system` takes precedence if
+        both are set.
+      '';
+    };
+    systems = lib.mkOption {
+      type = types.listOf types.str;
+      default = [ ];
+      example = [
+        "x86_64-linux"
+        "aarch64-linux"
+      ];
+      description = ''
+        The system types the build machine can execute derivations on.
+        Either this attribute or {var}`system` must be
+        present, where {var}`system` takes precedence if
+        both are set.
+      '';
+    };
+    sshUser = lib.mkOption {
+      type = types.nullOr types.str;
+      default = null;
+      example = "builder";
+      description = ''
+        The username to log in as on the remote host. This user must be
+        able to log in and run nix commands non-interactively. It must
+        also be privileged to build derivations, so must be included in
+        {option}`nix.settings.trusted-users`.
+      '';
+    };
+    sshKey = lib.mkOption {
+      type = types.nullOr types.str;
+      default = null;
+      example = "/root/.ssh/id_buildhost_builduser";
+      description = ''
+        The path to the SSH private key with which to authenticate on
+        the build machine. The private key must not have a passphrase.
+        If null, the building user (root on NixOS machines) must have an
+        appropriate ssh configuration to log in non-interactively.
+
+        Note that for security reasons, this path must point to a file
+        in the local filesystem, *not* to the nix store.
+      '';
+    };
+    maxJobs = lib.mkOption {
+      type = types.int;
+      default = 1;
+      description = ''
+        The number of concurrent jobs the build machine supports. The
+        build machine will enforce its own limits, but this allows hydra
+        to schedule better since there is no work-stealing between build
+        machines.
+      '';
+    };
+    speedFactor = lib.mkOption {
+      type = types.int;
+      default = 1;
+      description = ''
+        The relative speed of this builder. This is an arbitrary integer
+        that indicates the speed of this builder, relative to other
+        builders. Higher is faster.
+      '';
+    };
+    mandatoryFeatures = lib.mkOption {
+      type = types.listOf types.str;
+      default = [ ];
+      example = [ "big-parallel" ];
+      description = ''
+        A list of features mandatory for this builder. The builder will
+        be ignored for derivations that don't require all features in
+        this list. All mandatory features are automatically included in
+        {var}`supportedFeatures`.
+      '';
+    };
+    supportedFeatures = lib.mkOption {
+      type = types.listOf types.str;
+      default = [ ];
+      example = [
+        "kvm"
+        "big-parallel"
+      ];
+      description = ''
+        A list of features supported by this builder. The builder will
+        be ignored for derivations that require features not in this
+        list.
+      '';
+    };
+    publicHostKey = lib.mkOption {
+      type = types.nullOr types.str;
+      default = null;
+      description = ''
+        The (base64-encoded) public host key of this builder. The field
+        is calculated via {command}`base64 -w0 /etc/ssh/ssh_host_type_key.pub`.
+        If null, SSH will use its regular known-hosts file when connecting.
+      '';
+    };
+    rendered = mkOption {
+      internal = true;
+      readOnly = true;
+      type = types.str;
+      default = mkRemoteBuilderDesc config;
+    };
+  };
+}
