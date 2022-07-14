From: "Lars Jellema" <lars.jellema@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/mlflow: init module
Date: Thu, 14 Jul 2022 14:34:15 +0000
Message-ID: <181484.patch.58364e8d7e0b@nixpkgs.nixlore.dev>
In-Reply-To: <181484@nixpkgs.nixlore.dev>
References: <181484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181484/commits/58364e8d7e0ba6b4b563a51b0ee20b6ccb6e0458
X-GitHub-Login: Lucus16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |   5 +
 .../manual/release-notes/rl-2705.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 .../services/development/mlflow/default.nix   | 146 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/mlflow.nix                        |  16 ++
 .../python-modules/mlflow/default.nix         |   3 +
 7 files changed, 174 insertions(+)
 create mode 100644 nixos/modules/services/development/mlflow/default.nix
 create mode 100644 nixos/tests/mlflow.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 3db446864cc3..48fa70fa13fd 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -6460,6 +6460,11 @@
     name = "0xda157";
     keys = [ { fingerprint = "5A66 FF95 36DE B501 DDD2  1647 B7AC 1B10 365D 45FF"; } ];
   };
+  daanrs = {
+    name = "daanrs";
+    github = "daanrs";
+    githubId = 26031445;
+  };
   dabao1955 = {
     email = "dabao1955@163.com";
     github = "dabao1955";
diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index f5dfe90c7fbb..e466f19b5d3b 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -14,6 +14,8 @@
 
 - [LiberaForms](https://liberaforms.org), a libre software tool for creating online forms. Available as [services.liberaforms](#opt-services.liberaforms.enable).
 
+- [mlflow](https://mlflow.org/), an open source platform to manage the ML lifecycle, including experimentation, reproducibility, deployment, and a central model registry. Available as [services.mlflow](#opt-services.mlflow.enable).
+
 - [RPCS3](https://rpcs3.net), a PlayStation 3 emulator and debugger. Available as [programs.rpcs3](#opt-programs.rpcs3.enable). It also raises the hard `memlock` limit so RPCS3 can lock the 2 GiB it requests on startup.
 
 ## Backward Incompatibilities {#sec-release-27.05-incompatibilities}
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index f94da27e010a..64f783d37387 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -655,6 +655,7 @@
   ./services/development/labgrid/coordinator.nix
   ./services/development/livebook.nix
   ./services/development/lorri.nix
+  ./services/development/mlflow/default.nix
   ./services/development/nixseparatedebuginfod2.nix
   ./services/development/rstudio-server/default.nix
   ./services/development/turborepo-remote-cache.nix
diff --git a/nixos/modules/services/development/mlflow/default.nix b/nixos/modules/services/development/mlflow/default.nix
new file mode 100644
index 000000000000..43d13ed35e3e
--- /dev/null
+++ b/nixos/modules/services/development/mlflow/default.nix
@@ -0,0 +1,146 @@
+{
+  options,
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.services.mlflow;
+
+  keyToFlag = k: (if lib.stringLength k == 1 then "-" else "--") + k;
+
+  toFlags =
+    k: v:
+    if v == false || v == null then
+      ""
+    else if v == true then
+      keyToFlag k
+    else if lib.isList v then
+      lib.concatMapStringsSep " " (toFlags k) v
+    else
+      "${keyToFlag k} ${toString v}";
+
+  flags = lib.concatStringsSep " " (lib.mapAttrsToList toFlags cfg.settings);
+
+  valueType =
+    with lib.types;
+    nullOr (oneOf [
+      bool
+      float
+      int
+      package
+      path
+      port
+      str
+    ]);
+
+  settingsType =
+    with lib.types;
+    submodule {
+      freeformType = attrsOf (oneOf [
+        valueType
+        (listOf valueType)
+      ]);
+      options = {
+        host = lib.mkOption {
+          type = str;
+          default = "127.0.0.1";
+          description = ''
+            The IP address the mlflow server should listen on.
+          '';
+        };
+
+        port = lib.mkOption {
+          type = port;
+          default = 5000;
+          description = ''
+            The TCP port the mlflow server should listen on.
+          '';
+        };
+
+        default-artifact-root = lib.mkOption {
+          type = str;
+          default =
+            if cfg.settings.serve-artifacts or false then "mlflow-artifacts:/" else "/var/lib/mlflow/mlruns";
+
+          defaultText = lib.literalExpression ''
+            if cfg.settings.serve-artifacts or false then
+              "mlflow-artifacts:/"
+            else
+              "/var/lib/mlflow/mlruns"
+          '';
+
+          description = ''
+            Directory in which to store artifacts for any new experiments
+            created. For tracking server backends that rely on SQL, this option
+            is required in order to store artifacts.
+          '';
+        };
+
+        backend-store-uri = lib.mkOption {
+          type = str;
+          default = "sqlite:////var/lib/mlflow/mlruns.db";
+          description = ''
+            URI to which to persist experiment and run data.
+
+            Acceptable URIs are SQLAlchemy-compatible database connection
+            strings (e.g. 'sqlite:///path/to/file.db') or local filesystem URIs
+            (e.g. 'file:///absolute/path/to/directory'). Using a SQL-backed
+            store is required for a number of features.
+          '';
+        };
+      };
+    };
+
+in
+{
+  options.services.mlflow = {
+    enable = lib.mkEnableOption "the MLflow tracking server";
+
+    package = lib.mkPackageOption pkgs [ "python3Packages" "mlflow" ] { };
+
+    settings = lib.mkOption {
+      type = settingsType;
+      default = { };
+      description = ''
+        Settings for mlflow server, passed to it as flags.
+      '';
+
+      example = lib.literalExpression ''
+        {
+          serve-artifacts = true;
+        }
+      '';
+    };
+
+    autoUpgrade = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = ''
+        Automatically upgrade the mlflow backend store to new schema versions.
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    systemd.services.mlflow = {
+      wantedBy = [ "multi-user.target" ];
+      path = [ cfg.package ];
+      serviceConfig = {
+        StateDirectory = "mlflow";
+        DynamicUser = true;
+        WorkingDirectory = "/var/lib/mlflow";
+      };
+
+      script =
+        lib.optionalString cfg.autoUpgrade ''
+          mlflow db upgrade ${cfg.settings.backend-store-uri}
+        ''
+        + ''
+          mlflow server ${flags}
+        '';
+    };
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index bc3348b0be30..784586f61d25 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1151,6 +1151,7 @@ in
   misskey = runTest ./misskey.nix;
   mitmproxy = runTest ./mitmproxy.nix;
   mjolnir = runTest ./matrix/mjolnir.nix;
+  mlflow = runTest ./mlflow.nix;
   mobilizon = runTest ./mobilizon.nix;
   mod_perl = runTest ./mod_perl.nix;
   modular-service-etc = runTest ./modular-service-etc/test.nix;
diff --git a/nixos/tests/mlflow.nix b/nixos/tests/mlflow.nix
new file mode 100644
index 000000000000..02b851fd4569
--- /dev/null
+++ b/nixos/tests/mlflow.nix
@@ -0,0 +1,16 @@
+{ lib, ... }: {
+  name = "mlflow";
+  meta.maintainers = [ lib.maintainers.daanrs ];
+
+  nodes.machine = { ... }: {
+    services.mlflow.enable = true;
+    virtualisation.memorySize = 2048;
+  };
+
+  testScript = ''
+    with subtest("Web interface gets ready"):
+        machine.wait_for_unit("mlflow.service")
+        # Wait until server accepts connections
+        machine.wait_until_succeeds("curl -fs localhost:5000")
+  '';
+}
diff --git a/pkgs/development/python-modules/mlflow/default.nix b/pkgs/development/python-modules/mlflow/default.nix
index c125e6da3751..90c03ffff921 100644
--- a/pkgs/development/python-modules/mlflow/default.nix
+++ b/pkgs/development/python-modules/mlflow/default.nix
@@ -17,6 +17,7 @@
   matplotlib,
   mlflow-skinny,
   mlflow-tracing,
+  nixosTests,
   numpy,
   pandas,
   pyarrow,
@@ -81,6 +82,8 @@ buildPythonPackage (finalAttrs: {
   # - Most (all ?) tests require internet access anyway.
   doCheck = false;
 
+  passthru.tests = { inherit (nixosTests) mlflow; };
+
   meta = {
     description = "Open source platform for the machine learning lifecycle";
     mainProgram = "mlflow";
