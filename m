From: "pennae" <github@quasiparticle.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/systemd: provide a typed interface to Exec directives
Date: Sun, 09 Jan 2022 15:35:10 +0000
Message-ID: <154154.patch.3bc3200fa3e5@nixpkgs.nixlore.dev>
In-Reply-To: <154154@nixpkgs.nixlore.dev>
References: <154154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154154/commits/3bc3200fa3e50f60ef9083b2212141014a283cd0
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

implements #154123
---
 nixos/lib/systemd-unit-options.nix    | 143 ++++++++++++++++++++++++--
 nixos/lib/utils.nix                   |  17 +++
 nixos/modules/system/boot/systemd.nix |  68 +++++++++---
 nixos/tests/all-tests.nix             |   1 +
 nixos/tests/empty-file                |   0
 nixos/tests/systemd-escaping.nix      |  37 +++++++
 6 files changed, 247 insertions(+), 19 deletions(-)
 create mode 100644 nixos/tests/empty-file
 create mode 100644 nixos/tests/systemd-escaping.nix

diff --git a/nixos/lib/systemd-unit-options.nix b/nixos/lib/systemd-unit-options.nix
index 01f954a4d3e0..69696fe7d042 100644
--- a/nixos/lib/systemd-unit-options.nix
+++ b/nixos/lib/systemd-unit-options.nix
@@ -231,6 +231,79 @@ in rec {
   };
 
 
+  systemdCommandExpansion = types.attrsOf types.str // {
+    name = "systemdCommandExpansion";
+    description = "systemd-expanded string";
+    check = x: isAttrs x && elem (attrNames x) [ ["env"] ["substitute"] ];
+    merge = mergeOneOption;
+  };
+
+  serviceCommandType = types.submodule ({ config, options, ... }: {
+    options = {
+      argv0 = mkOption {
+        default = null;
+        type = with types; nullOr (oneOf [ str systemdCommandExpansion ]);
+        description = ''
+          Override argv[0] (the executable name given to the command).
+        '';
+      };
+
+      mayFail = mkOption {
+        default = false;
+        type = types.bool;
+        description = ''
+          Do not consider it a failure when this command returns a non-zero
+          exit status.
+        '';
+      };
+
+      unrestricted = mkOption {
+        default = null;
+        type = with types; nullOr (enum [ "all" "credentials" ]);
+        description = ''
+          If "all": run this command with full privileges, regardless of configured
+          privilege restrictions (equivalent to the system "+" command prefix).
+
+          If "credentials": do not apply user and group settings when running the
+          command (equivalent to the systemd "!" command prefix).
+        '';
+      };
+
+      exe = mkOption {
+        type = with types; nullOr str;
+        description = ''
+          Command to run. Mutually exclusive with `script`.
+        '';
+      };
+
+      script = mkOption {
+        default = null;
+        type = with types; nullOr lines;
+        description = ''
+          Script to run. Mutually exclusive with `exe`.
+        '';
+      };
+
+      args = mkOption {
+        default = [ ];
+        type = with types; listOf (oneOf [ str systemdCommandExpansion int float ]);
+        description = ''
+          Arguments passed to the command. Arguments will not be expanded
+          by systemd unless requested.
+
+          To expand an environment variable `X` use `{ env = "X"; }`.
+
+          To apply all systemd substitutions to a string use `{ substitute = "..."; }`.
+        '';
+      };
+    };
+
+    config = {
+      exe = mkIf (config.script != null)
+        (mkDerivedConfig (options.script) builtins.toFile);
+    };
+  });
+
   serviceOptions = commonUnitOptions // {
 
     environment = mkOption {
@@ -265,10 +338,22 @@ in rec {
       '';
     };
 
+    startCommands = mkOption {
+      type = types.listOf serviceCommandType;
+      default = [ ];
+      description = ''
+        Command executed as the service's main process.
+        Mutually exclusive with script.
+      '';
+    };
+
     script = mkOption {
-      type = types.lines;
+      type = with types; nullOr lines;
       default = "";
-      description = "Shell commands executed as the service's main process.";
+      description = ''
+        Shell commands executed as the service's main process.
+        Mutually exclusive with startCommands.
+      '';
     };
 
     scriptArgs = mkOption {
@@ -277,12 +362,30 @@ in rec {
       description = "Arguments passed to the main process script.";
     };
 
+    preStartCommands = mkOption {
+      type = types.listOf serviceCommandType;
+      default = [ ];
+      description = ''
+        Commands executed before the service's main process
+        is started. Mutually exclusive with preStart.
+      '';
+    };
+
     preStart = mkOption {
       type = types.lines;
       default = "";
       description = ''
         Shell commands executed before the service's main process
-        is started.
+        is started. Mutually exclusive with preStartCommands.
+      '';
+    };
+
+    postStartCommands = mkOption {
+      type = types.listOf serviceCommandType;
+      default = [ ];
+      description = ''
+        Commands executed after the service's main process
+        is started. Mutually exclusive with postStart.
       '';
     };
 
@@ -291,7 +394,16 @@ in rec {
       default = "";
       description = ''
         Shell commands executed after the service's main process
-        is started.
+        is started. Mutually exclusive with postStartCommands.
+      '';
+    };
+
+    reloadCommands = mkOption {
+      type = types.listOf serviceCommandType;
+      default = [ ];
+      description = ''
+        Commands executed to reload the service's main process.
+        Mutually exclusive with reload.
       '';
     };
 
@@ -300,7 +412,16 @@ in rec {
       default = "";
       description = ''
         Shell commands executed when the service's main process
-        is reloaded.
+        is reloaded. Mutually exclusive with reloadStartCommands.
+      '';
+    };
+
+    stopCommands = mkOption {
+      type = types.listOf serviceCommandType;
+      default = [ ];
+      description = ''
+        Commands executed to stop the service.
+        Mutually exclusive with preStop.
       '';
     };
 
@@ -309,6 +430,16 @@ in rec {
       default = "";
       description = ''
         Shell commands executed to stop the service.
+        Mutually exclusive with stopCommands.
+      '';
+    };
+
+    postStopCommands = mkOption {
+      type = types.listOf serviceCommandType;
+      default = [ ];
+      description = ''
+        Commands executed after the service's main process
+        has exited.Mutually exclusive with postStop.
       '';
     };
 
@@ -317,7 +448,7 @@ in rec {
       default = "";
       description = ''
         Shell commands executed after the service's main process
-        has exited.
+        has exited. Mutually exclusive with postStopCommands.
       '';
     };
 
diff --git a/nixos/lib/utils.nix b/nixos/lib/utils.nix
index bbebf8ba35a0..ea9b45d26626 100644
--- a/nixos/lib/utils.nix
+++ b/nixos/lib/utils.nix
@@ -45,6 +45,23 @@ rec {
    replaceChars ["/" "-" " "] ["-" "\\x2d" "\\x20"]
    (removePrefix "/" s);
 
+  # Quotes an argument for use in Exec* service lines.
+  # systemd accepts "-quoted strings with escape sequences, toJSON produces
+  # a subset of these.
+  # Additionally we escape % to disallow expansion of % specifiers. Any lone ;
+  # in the input will be turned it ";" and thus lose its special meaning.
+  # Every $ is escaped to $$, this makes it unnecessary to disable environment
+  # substitution for the directive.
+  escapeSystemdExecArg = arg:
+    let
+      s = builtins.toJSON (if builtins.isPath arg then "${arg}" else toString arg);
+    in
+      replaceChars [ "%" "$" ] [ "%%" "$$" ] s;
+
+  # Quotes a list of arguments into a single string for use in a Exec*
+  # line.
+  escapeSystemdExecArgs = concatMapStringsSep " " escapeSystemdExecArg;
+
   # Returns a system path for a given shell package
   toShellPath = shell:
     if types.shellPackage.check shell then
diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index ec5dea075bbc..60ff46dff95b 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -261,7 +261,31 @@ let
     };
   };
 
-  serviceConfig = { name, config, ... }: {
+  serviceCommand = { argv0, mayFail, unrestricted, exe, args, ... }:
+    let
+      prefixes =
+        optionalString (argv0 != null) "@"
+        + optionalString mayFail "-"
+        + optionalString (unrestricted == "all") "+"
+        + optionalString (unrestricted == "credentials") "!";
+      format = arg:
+        if arg ? env
+          then "\${${arg.env}}"
+        else if arg ? substitute
+          then arg.substitute
+        else
+          escapeSystemdExecArg arg;
+      maybeArgv0 = optionalString (argv0 != null) (format argv0);
+    in
+      "${prefixes}${exe} ${maybeArgv0} ${concatMapStringsSep " " format args}";
+
+  scriptToCommands = name: args: script:
+    [ {
+      exe = makeJobScript name script;
+      args = mkIf (args != "") [ { substitute = args; } ];
+    } ];
+
+  serviceConfig = { name, config, options, ... }: {
     config = mkMerge
       [ { # Default path for systemd services.  Should be quite minimal.
           path = mkAfter
@@ -274,28 +298,46 @@ let
           environment.PATH = "${makeBinPath config.path}:${makeSearchPathOutput "bin" "sbin" config.path}";
         }
         (mkIf (config.preStart != "")
-          { serviceConfig.ExecStartPre =
-              [ (makeJobScript "${name}-pre-start" config.preStart) ];
+          { preStartCommands = mkDerivedConfig options.preStart
+              (scriptToCommands "${name}-pre-start" "");
+          })
+        (mkIf (config.preStartCommands != [ ])
+          { serviceConfig.ExecStartPre = map serviceCommand config.preStartCommands;
           })
         (mkIf (config.script != "")
-          { serviceConfig.ExecStart =
-              makeJobScript "${name}-start" config.script + " " + config.scriptArgs;
+          { startCommands = mkDerivedConfig options.script
+              (scriptToCommands "${name}-start" config.scriptArgs);
+          })
+        (mkIf (config.startCommands != [ ])
+          { serviceConfig.ExecStart = map serviceCommand config.startCommands;
           })
         (mkIf (config.postStart != "")
-          { serviceConfig.ExecStartPost =
-              [ (makeJobScript "${name}-post-start" config.postStart) ];
+          { postStartCommands = mkDerivedConfig options.postStart
+              (scriptToCommands "${name}-post-start" "");
+          })
+        (mkIf (config.postStartCommands != [ ])
+          { serviceConfig.ExecStartPost = map serviceCommand config.postStartCommands;
           })
         (mkIf (config.reload != "")
-          { serviceConfig.ExecReload =
-              makeJobScript "${name}-reload" config.reload;
+          { reloadCommands = mkDerivedConfig options.reload
+              (scriptToCommands "${name}-reload" "");
+          })
+        (mkIf (config.reloadCommands != [ ])
+          { serviceConfig.ExecReload = map serviceCommand config.reloadCommands;
           })
         (mkIf (config.preStop != "")
-          { serviceConfig.ExecStop =
-              makeJobScript "${name}-pre-stop" config.preStop;
+          { stopCommands = mkDerivedConfig options.preStop
+              (scriptToCommands "${name}-pre-stop" "");
+          })
+        (mkIf (config.stopCommands != [ ])
+          { serviceConfig.ExecStop = map serviceCommand config.stopCommands;
           })
         (mkIf (config.postStop != "")
-          { serviceConfig.ExecStopPost =
-              makeJobScript "${name}-post-stop" config.postStop;
+          { postStopCommands = mkDerivedConfig options.postStop
+              (scriptToCommands "${name}-post-stop" "");
+          })
+        (mkIf (config.postStopCommands != [ ])
+          { serviceConfig.ExecStopPost = map serviceCommand config.postStopCommands;
           })
       ];
   };
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 9f3e97ceb13d..01708fe06792 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -459,6 +459,7 @@ in
   systemd-boot = handleTest ./systemd-boot.nix {};
   systemd-confinement = handleTest ./systemd-confinement.nix {};
   systemd-cryptenroll = handleTest ./systemd-cryptenroll.nix {};
+  systemd-escaping = handleTest ./systemd-escaping.nix {};
   systemd-journal = handleTest ./systemd-journal.nix {};
   systemd-networkd = handleTest ./systemd-networkd.nix {};
   systemd-networkd-dhcpserver = handleTest ./systemd-networkd-dhcpserver.nix {};
diff --git a/nixos/tests/empty-file b/nixos/tests/empty-file
new file mode 100644
index 000000000000..e69de29bb2d1
diff --git a/nixos/tests/systemd-escaping.nix b/nixos/tests/systemd-escaping.nix
new file mode 100644
index 000000000000..15a733fd4378
--- /dev/null
+++ b/nixos/tests/systemd-escaping.nix
@@ -0,0 +1,37 @@
+import ./make-test-python.nix ({ pkgs, ... }:
+
+let
+  echoAll = pkgs.writeScript "echo-all" ''
+    #! ${pkgs.runtimeShell}
+    for s in "$@"; do
+      printf '%s\n' "$s"
+    done
+  '';
+  # deliberately using a local empty file instead of pkgs.emptyFile to have
+  # a non-store path in the test
+  args = [ "a%Nything" "lang=\${LANG}" ";" "/bin/sh -c date" ./empty-file ];
+in
+{
+  name = "systemd-escaping";
+
+  machine = { pkgs, lib, utils, ... }: {
+    systemd.services.echo =
+      { description = "Echo to the journal";
+        serviceConfig.Type = "oneshot";
+        serviceConfig.ExecStart = ''
+          ${echoAll} ${utils.escapeSystemdExecArgs args}
+        '';
+      };
+  };
+
+  testScript = ''
+    machine.wait_for_unit("multi-user.target")
+    machine.succeed("systemctl start echo.service")
+    logs = machine.succeed("journalctl -u echo.service -o cat")
+    assert "a%Nything" in logs
+    assert "lang=''${LANG}" in logs
+    assert ";" in logs
+    assert "/bin/sh -c date" in logs
+    assert "/nix/store/ij3gw72f4n5z4dz6nnzl1731p9kmjbwr-empty-file" in logs
+  '';
+})
