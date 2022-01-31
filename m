From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] nixos/thelounge: add users option
Date: Mon, 31 Jan 2022 04:20:16 +0000
Message-ID: <157477.patch.f2ff12fdce20@nixpkgs.nixlore.dev>
In-Reply-To: <157477@nixpkgs.nixlore.dev>
References: <157477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157477/commits/f2ff12fdce204fb10c5c79806f1e692216908775
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../from_md/release-notes/rl-2211.section.xml |   6 +
 .../manual/release-notes/rl-2211.section.md   |   2 +
 nixos/modules/module-list.nix                 |   2 +-
 .../modules/services/networking/thelounge.nix | 106 ----------
 .../services/networking/thelounge/default.nix | 192 ++++++++++++++++++
 .../networking/thelounge/update-users.py      |  79 +++++++
 nixos/tests/all-tests.nix                     |   2 +-
 nixos/tests/thelounge.nix                     |  29 ---
 nixos/tests/thelounge/default.nix             | 139 +++++++++++++
 nixos/tests/thelounge/test-runner.py          |  74 +++++++
 10 files changed, 494 insertions(+), 137 deletions(-)
 delete mode 100644 nixos/modules/services/networking/thelounge.nix
 create mode 100644 nixos/modules/services/networking/thelounge/default.nix
 create mode 100644 nixos/modules/services/networking/thelounge/update-users.py
 delete mode 100644 nixos/tests/thelounge.nix
 create mode 100644 nixos/tests/thelounge/default.nix
 create mode 100644 nixos/tests/thelounge/test-runner.py

diff --git a/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml
index bb5ada67ee2a..976ac222b895 100644
--- a/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml
+++ b/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml
@@ -224,6 +224,12 @@
           and <literal>next</literal>.
         </para>
       </listitem>
+      <listitem>
+        <para>
+          The option <literal>services.thelounge.users</literal> has
+          been added to allow managing users within The Lounge.
+        </para>
+      </listitem>
       <listitem>
         <para>
           The Barco ClickShare driver/client package
diff --git a/nixos/doc/manual/release-notes/rl-2211.section.md b/nixos/doc/manual/release-notes/rl-2211.section.md
index f9eb3ba657c5..c37b8a19e8a9 100644
--- a/nixos/doc/manual/release-notes/rl-2211.section.md
+++ b/nixos/doc/manual/release-notes/rl-2211.section.md
@@ -88,6 +88,8 @@ In addition to numerous new and upgraded packages, this release has the followin
 
 - `bsp-layout` no longer uses the command `cycle` to switch to other window layouts, as it got replaced by the commands `previous` and `next`.
 
+- The option `services.thelounge.users` has been added to allow managing users within The Lounge.
+
 - The Barco ClickShare driver/client package `pkgs.clickshare-csc1` and the option `programs.clickshare-csc1.enable` have been removed,
   as it requires `qt4`, which reached its end-of-life 2015 and will no longer be supported by nixpkgs.
   [According to Barco](https://www.barco.com/de/support/knowledge-base/4380-can-i-use-linux-os-with-clickshare-base-units) many of their base unit models can be used with Google Chrome and the Google Cast extension.
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 223705609e14..1c952973bcba 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -939,7 +939,7 @@
   ./services/networking/tedicross.nix
   ./services/networking/tetrd.nix
   ./services/networking/teleport.nix
-  ./services/networking/thelounge.nix
+  ./services/networking/thelounge
   ./services/networking/tinc.nix
   ./services/networking/tinydns.nix
   ./services/networking/tftpd.nix
diff --git a/nixos/modules/services/networking/thelounge.nix b/nixos/modules/services/networking/thelounge.nix
deleted file mode 100644
index a5118fd8b339..000000000000
--- a/nixos/modules/services/networking/thelounge.nix
+++ /dev/null
@@ -1,106 +0,0 @@
-{ pkgs, lib, config, ... }:
-
-with lib;
-
-let
-  cfg = config.services.thelounge;
-  dataDir = "/var/lib/thelounge";
-  configJsData = "module.exports = " + builtins.toJSON (
-    { inherit (cfg) public port; } // cfg.extraConfig
-  );
-  pluginManifest = {
-    dependencies = builtins.listToAttrs (builtins.map (pkg: { name = getName pkg; value = getVersion pkg; }) cfg.plugins);
-  };
-  plugins = pkgs.runCommandLocal "thelounge-plugins" { } ''
-    mkdir -p $out/node_modules
-    echo ${escapeShellArg (builtins.toJSON pluginManifest)} >> $out/package.json
-    ${concatMapStringsSep "\n" (pkg: ''
-    ln -s ${pkg}/lib/node_modules/${getName pkg} $out/node_modules/${getName pkg}
-    '') cfg.plugins}
-  '';
-in
-{
-  imports = [ (mkRemovedOptionModule [ "services" "thelounge" "private" ] "The option was renamed to `services.thelounge.public` to follow upstream changes.") ];
-
-  options.services.thelounge = {
-    enable = mkEnableOption "The Lounge web IRC client";
-
-    public = mkOption {
-      type = types.bool;
-      default = false;
-      description = ''
-        Make your The Lounge instance public.
-        Setting this to <literal>false</literal> will require you to configure user
-        accounts by using the (<command>thelounge</command>) command or by adding
-        entries in <filename>${dataDir}/users</filename>. You might need to restart
-        The Lounge after making changes to the state directory.
-      '';
-    };
-
-    port = mkOption {
-      type = types.port;
-      default = 9000;
-      description = "TCP port to listen on for http connections.";
-    };
-
-    extraConfig = mkOption {
-      default = { };
-      type = types.attrs;
-      example = literalExpression ''{
-        reverseProxy = true;
-        defaults = {
-          name = "Your Network";
-          host = "localhost";
-          port = 6697;
-        };
-      }'';
-      description = ''
-        The Lounge's <filename>config.js</filename> contents as attribute set (will be
-        converted to JSON to generate the configuration file).
-
-        The options defined here will be merged to the default configuration file.
-        Note: In case of duplicate configuration, options from <option>extraConfig</option> have priority.
-
-        Documentation: <link xlink:href="https://thelounge.chat/docs/server/configuration" />
-      '';
-    };
-
-    plugins = mkOption {
-      default = [ ];
-      type = types.listOf types.package;
-      example = literalExpression "[ pkgs.theLoungePlugins.themes.solarized ]";
-      description = ''
-        The Lounge plugins to install. Plugins can be found in
-        <literal>pkgs.theLoungePlugins.plugins</literal> and <literal>pkgs.theLoungePlugins.themes</literal>.
-      '';
-    };
-  };
-
-  config = mkIf cfg.enable {
-    users.users.thelounge = {
-      description = "The Lounge service user";
-      group = "thelounge";
-      isSystemUser = true;
-    };
-
-    users.groups.thelounge = { };
-
-    systemd.services.thelounge = {
-      description = "The Lounge web IRC client";
-      wantedBy = [ "multi-user.target" ];
-      preStart = "ln -sf ${pkgs.writeText "config.js" configJsData} ${dataDir}/config.js";
-      environment.THELOUNGE_PACKAGES = mkIf (cfg.plugins != [ ]) "${plugins}";
-      serviceConfig = {
-        User = "thelounge";
-        StateDirectory = baseNameOf dataDir;
-        ExecStart = "${pkgs.thelounge}/bin/thelounge start";
-      };
-    };
-
-    environment.systemPackages = [ pkgs.thelounge ];
-  };
-
-  meta = {
-    maintainers = with lib.maintainers; [ winter ];
-  };
-}
diff --git a/nixos/modules/services/networking/thelounge/default.nix b/nixos/modules/services/networking/thelounge/default.nix
new file mode 100644
index 000000000000..596110b44b09
--- /dev/null
+++ b/nixos/modules/services/networking/thelounge/default.nix
@@ -0,0 +1,192 @@
+{ pkgs, lib, config, ... }:
+
+with lib;
+
+let
+  cfg = config.services.thelounge;
+  dataDir = "/var/lib/thelounge";
+  configJsData = "module.exports = " + builtins.toJSON (
+    { inherit (cfg) public port; } // cfg.extraConfig
+  );
+  pluginManifest = {
+    dependencies = builtins.listToAttrs (builtins.map (pkg: { name = getName pkg; value = getVersion pkg; }) cfg.plugins);
+  };
+  plugins = pkgs.runCommandLocal "thelounge-plugins" { } ''
+    mkdir -p $out/node_modules
+    echo ${escapeShellArg (builtins.toJSON pluginManifest)} >> $out/package.json
+    ${concatMapStringsSep "\n" (pkg: ''
+    ln -s ${pkg}/lib/node_modules/${getName pkg} $out/node_modules/${getName pkg}
+    '') cfg.plugins}
+  '';
+  userOptions = {
+    options =
+      let
+        passwordDesc = ''
+          This can be generated with <literal>mkpasswd -m bcrypt -R 11</literal>.
+        '';
+      in
+      {
+        hashedPassword = mkOption {
+          type = types.nullOr types.nonEmptyStr;
+          default = null;
+          description = ''
+            The hashed password for this user. ${passwordDesc}
+          '';
+        };
+
+        hashedPasswordFile = mkOption {
+          type = types.nullOr types.path;
+          default = null;
+          description = ''
+            The path to a file containing the hashed password for this user. ${passwordDesc}
+          '';
+        };
+
+        enableLogging = (mkEnableOption "message logging for this user") // { default = true; };
+      };
+  };
+in
+{
+  imports = [ (mkRemovedOptionModule [ "services" "thelounge" "private" ] "The option was renamed to `services.thelounge.public` to follow upstream changes.") ];
+
+  options.services.thelounge = {
+    enable = mkEnableOption "The Lounge web IRC client";
+
+    public = mkOption {
+      type = types.bool;
+      default = false;
+      description = ''
+        Make your The Lounge instance public.
+        Setting this to <literal>false</literal> will require you to configure user
+        accounts by using the (<command>thelounge</command>) command or by adding
+        entries in <filename>${dataDir}/users</filename>. You might need to restart
+        The Lounge after making changes to the state directory.
+      '';
+    };
+
+    port = mkOption {
+      type = types.port;
+      default = 9000;
+      description = "TCP port to listen on for http connections.";
+    };
+
+    extraConfig = mkOption {
+      default = { };
+      type = types.attrs;
+      example = literalExpression ''{
+        reverseProxy = true;
+        defaults = {
+          name = "Your Network";
+          host = "localhost";
+          port = 6697;
+        };
+      }'';
+      description = ''
+        The Lounge's <filename>config.js</filename> contents as attribute set (will be
+        converted to JSON to generate the configuration file).
+
+        The options defined here will be merged to the default configuration file.
+        Note: In case of duplicate configuration, options from <option>extraConfig</option> have priority.
+
+        Documentation: <link xlink:href="https://thelounge.chat/docs/server/configuration" />
+      '';
+    };
+
+    plugins = mkOption {
+      default = [ ];
+      type = types.listOf types.package;
+      example = literalExpression "[ pkgs.theLoungePlugins.themes.solarized ]";
+      description = ''
+        The Lounge plugins to install. Plugins can be found in
+        <literal>pkgs.theLoungePlugins.plugins</literal> and <literal>pkgs.theLoungePlugins.themes</literal>.
+      '';
+    };
+
+    users = mkOption {
+      type = types.attrsOf (types.submodule userOptions);
+      default = { };
+      example = literalExpression ''
+        john = {
+          hashedPassword = "$2b$05$fK.qf8vOxvOeSA4D3W0znOhkASuXTceypm6uwqPkrAHh7bWaji7U2";
+        };
+      '';
+      description = ''
+        A list of The Lounge users.
+      '';
+    };
+
+    mutableUsers = mkOption {
+      type = types.bool;
+      default = true;
+      description = ''
+        If set to <literal>true</literal>, you are free to add new users to The Lounge
+        with the ordinary <literal>thelounge add</literal> command.
+        On system activation, the existing list of users will be merged with the
+        list generated from the <literal>services.thelounge.users</literal> option.
+        The initial password for a user will be set
+        according to <literal>services.thelounge.users</literal>, but existing passwords
+        will not be changed.
+        <warning><para>
+        If set to <literal>false</literal>, the users list will simply
+        be replaced on system activation. This also
+        holds for the user passwords; all changed
+        passwords will be reset according to the
+        <literal>services.thelounge.users</literal> configuration on activation.
+        </para></warning>
+      '';
+    };
+  };
+
+  config = mkIf cfg.enable {
+    assertions = [
+      {
+        assertion = (builtins.length (builtins.attrNames cfg.users)) == 0 || !cfg.public;
+        message = "services.thelounge.users cannot be set if services.thelounge.public is true. (${toString (builtins.length (builtins.attrNames cfg.users))})";
+      }
+    ]
+    ++ mapAttrsToList
+      (name: user:
+        {
+          assertion = (user.hashedPassword != null && user.hashedPasswordFile == null) || (user.hashedPasswordFile != null && user.hashedPassword == null);
+          message = "Exactly one of services.thelounge.users.${name}.hashedPassword or services.thelounge.users.${name}.hashedPasswordFile must be set.";
+        }
+      )
+      cfg.users;
+
+    users.users.thelounge = {
+      description = "The Lounge service user";
+      group = "thelounge";
+      isSystemUser = true;
+    };
+
+    users.groups.thelounge = { };
+
+    systemd.services.thelounge = {
+      description = "The Lounge web IRC client";
+      wantedBy = [ "multi-user.target" ];
+      preStart =
+        let
+          script = pkgs.writers.writePython3 "thelounge-pre-start" { flakeIgnore = [ "E501" ]; } (builtins.readFile ./update-users.py);
+        in
+        ''
+          ${script} ${dataDir} \
+            ${pkgs.writeText "thelounge-config" configJsData} \
+            ${boolToString cfg.mutableUsers} \
+            ${escapeShellArg (builtins.toJSON cfg.users)}
+        '';
+      environment.THELOUNGE_PACKAGES = mkIf (cfg.plugins != [ ]) "${plugins}";
+      serviceConfig = {
+        User = "thelounge";
+        StateDirectory = baseNameOf dataDir;
+        ExecStart = "${pkgs.thelounge}/bin/thelounge start";
+      };
+    };
+
+    environment.systemPackages = [ pkgs.thelounge ];
+  };
+
+  meta = {
+    maintainers = with lib.maintainers; [ winter ];
+  };
+}
+
diff --git a/nixos/modules/services/networking/thelounge/update-users.py b/nixos/modules/services/networking/thelounge/update-users.py
new file mode 100644
index 000000000000..3f86c56de40b
--- /dev/null
+++ b/nixos/modules/services/networking/thelounge/update-users.py
@@ -0,0 +1,79 @@
+import json
+import os
+import sys
+
+dataDir = sys.argv[1]
+configPath = sys.argv[2]
+mutableUsers = True if sys.argv[3] == "true" else False
+users = json.loads(sys.argv[4])
+
+
+def get_path(user):
+    return f"{dataDir}/users/{user}.json"
+
+
+def get_password(options):
+    if options["hashedPasswordFile"] is None:
+        return options["hashedPassword"]
+    else:
+        with open(options["hashedPasswordFile"]) as f:
+            return f.readline()
+
+
+print(f"mutable users = {mutableUsers}")
+
+try:
+    os.remove(f"{dataDir}/config.js")
+except FileNotFoundError:
+    pass
+
+os.symlink(configPath, f"{dataDir}/config.js")
+
+os.makedirs(f"{dataDir}/users", exist_ok=True)
+
+first = []
+
+for (user, options) in users.items():
+    path = get_path(user)
+
+    if not os.path.exists(path):
+        with open(path, "w") as f:
+            json.dump(
+                {"password": get_password(options), "log": options["enableLogging"]}, f
+            )
+
+        first.append(user)
+
+if mutableUsers:
+    path = f"{dataDir}/nixos-users.json"
+
+    nixosUsers = None
+    if os.path.exists(path):
+        with open(path) as f:
+            nixosUsers = json.load(f)
+
+    if nixosUsers is not None:
+        for user in nixosUsers.keys():
+            if user not in users.keys():
+                os.remove(f"{dataDir}/users/{user}.json")
+
+    with open(path, "w") as f:
+        json.dump(users, f)
+else:
+    for user in os.listdir(f"{dataDir}/users"):
+        if user.removesuffix(".json") not in users.keys():
+            os.remove(f"{dataDir}/users/{user}")
+
+    for (user, options) in users.items():
+        if user not in first:
+            path = get_path(user)
+
+            user = None
+            with open(path) as f:
+                user = json.load(f)
+
+            user["password"] = get_password(options)
+            user["log"] = options["enableLogging"]
+
+            with open(path, "w") as f:
+                json.dump(user, f)
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index e08be48db24f..79b8c93044fc 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -555,7 +555,7 @@ in {
   teeworlds = handleTest ./teeworlds.nix {};
   telegraf = handleTest ./telegraf.nix {};
   teleport = handleTest ./teleport.nix {};
-  thelounge = handleTest ./thelounge.nix {};
+  thelounge = handleTest ./thelounge {};
   terminal-emulators = handleTest ./terminal-emulators.nix {};
   tiddlywiki = handleTest ./tiddlywiki.nix {};
   tigervnc = handleTest ./tigervnc.nix {};
diff --git a/nixos/tests/thelounge.nix b/nixos/tests/thelounge.nix
deleted file mode 100644
index e9b85685bf2d..000000000000
--- a/nixos/tests/thelounge.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-import ./make-test-python.nix {
-  nodes = {
-    private = { config, pkgs, ... }: {
-      services.thelounge = {
-        enable = true;
-        plugins = [ pkgs.theLoungePlugins.themes.solarized ];
-      };
-    };
-
-    public = { config, pkgs, ... }: {
-      services.thelounge = {
-        enable = true;
-        public = true;
-      };
-    };
-  };
-
-  testScript = ''
-    start_all()
-
-    for machine in machines:
-      machine.wait_for_unit("thelounge.service")
-      machine.wait_for_open_port(9000)
-
-    private.wait_until_succeeds("journalctl -u thelounge.service | grep thelounge-theme-solarized")
-    private.wait_until_succeeds("journalctl -u thelounge.service | grep 'in private mode'")
-    public.wait_until_succeeds("journalctl -u thelounge.service | grep 'in public mode'")
-  '';
-}
diff --git a/nixos/tests/thelounge/default.nix b/nixos/tests/thelounge/default.nix
new file mode 100644
index 000000000000..4580daf85ef3
--- /dev/null
+++ b/nixos/tests/thelounge/default.nix
@@ -0,0 +1,139 @@
+import ../make-test-python.nix {
+  nodes =
+    let
+      mkUnwrappedTestRunner =
+        pkgs: pkgs.writers.writePython3 "test-runner-unwrapped"
+          {
+            libraries = [ pkgs.python3Packages.aiohttp ];
+            flakeIgnore = [ "E501" ];
+          }
+          (builtins.readFile ./test-runner.py);
+      mkTestRunner = cfg: pkgs: pkgs.writeShellScriptBin "test-runner" ''
+        ${mkUnwrappedTestRunner pkgs} ${pkgs.lib.boolToString cfg.public} \
+          ${pkgs.lib.boolToString ((builtins.length cfg.plugins) > 0)} "$@"
+      '';
+      password123 = "$2b$11$SqnMvKNEERan67wC9pQZX.MnCX2yXsTjh/EM0RLwhuZWq.Y/rGFLu";
+      password321 = "$2b$11$hLH9.ym2E4HfhYjItUx7yusv5QvMPhHRZxU8v1QAtqtqVT5Z/wCxG";
+    in
+    {
+      private = { config, pkgs, ... }: {
+        services.thelounge = {
+          enable = true;
+          plugins = [ pkgs.theLoungePlugins.themes.solarized ];
+          users = {
+            john = {
+              hashedPassword = password123;
+            };
+            jane =
+              let
+                file = pkgs.writeTextFile {
+                  name = "jane-password";
+                  text = config.services.thelounge.users.john.hashedPassword;
+                };
+              in
+              {
+                hashedPasswordFile = "${file}";
+              };
+          };
+          mutableUsers = false;
+        };
+
+        environment.systemPackages = [ (mkTestRunner config.services.thelounge pkgs) ];
+
+        specialisation.rmUser = {
+          configuration = { config, pkgs, ... }: {
+            services.thelounge = {
+              enable = true;
+              users = {
+                john = {
+                  hashedPassword = password321;
+                };
+              };
+              mutableUsers = false;
+            };
+
+            environment.systemPackages = [ (mkTestRunner config.services.thelounge pkgs) ];
+          };
+          inheritParentConfig = false;
+        };
+      };
+
+      public = { config, pkgs, ... }: {
+        services.thelounge = {
+          enable = true;
+          public = true;
+        };
+
+        environment.systemPackages = [ (mkTestRunner config.services.thelounge pkgs) ];
+      };
+
+      privateMutable = { config, pkgs, ... }: {
+        services.thelounge = {
+          enable = true;
+          users = {
+            john = {
+              hashedPassword = password123;
+            };
+            jane = {
+              hashedPassword = config.services.thelounge.users.john.hashedPassword;
+            };
+          };
+        };
+
+        environment.systemPackages = [ (mkTestRunner config.services.thelounge pkgs) ];
+
+        specialisation.rmUser = {
+          configuration = { config, pkgs, ... }: {
+            services.thelounge = {
+              enable = true;
+              users = {
+                john = {
+                  hashedPassword = password321;
+                };
+              };
+            };
+
+            environment.systemPackages = [ (mkTestRunner config.services.thelounge pkgs) ];
+          };
+          inheritParentConfig = false;
+        };
+      };
+    };
+
+  testScript = ''
+    start_all()
+
+    def wait_for_machine(machine):
+      machine.wait_for_unit("thelounge.service")
+      machine.wait_for_open_port(9000)
+
+    with subtest("Public instance"):
+        wait_for_machine(public)
+        public.succeed("test-runner")
+
+    with subtest("Private instance (immutable users)"):
+        wait_for_machine(private)
+        private.succeed("test-runner john password123")
+        private.succeed("test-runner jane password123")
+
+        private.succeed("/run/current-system/specialisation/rmUser/bin/switch-to-configuration switch")
+        wait_for_machine(private)
+        private.succeed("test-runner john password321")
+        private.fail("test-runner jane password123")
+
+    with subtest("Private instance (mutable users)"):
+        import time
+
+        wait_for_machine(privateMutable)
+        privateMutable.succeed("test-runner jane password123")
+
+        privateMutable.succeed("sudo -u thelounge thelounge add bob --password foo")
+        time.sleep(3)
+        privateMutable.succeed("test-runner bob foo")
+
+        privateMutable.succeed("/run/current-system/specialisation/rmUser/bin/switch-to-configuration switch")
+        wait_for_machine(privateMutable)
+        privateMutable.fail("test-runner jane password123")
+        privateMutable.succeed("test-runner bob foo")
+  '';
+}
diff --git a/nixos/tests/thelounge/test-runner.py b/nixos/tests/thelounge/test-runner.py
new file mode 100644
index 000000000000..a9dceb850bd2
--- /dev/null
+++ b/nixos/tests/thelounge/test-runner.py
@@ -0,0 +1,74 @@
+import aiohttp
+import asyncio
+import json
+import sys
+
+
+async def main():
+    public = True if sys.argv[1] == "true" else False
+    hasThemes = True if sys.argv[2] == "true" else False
+    user = None
+    password = None
+
+    if len(sys.argv) == 5:
+        user = sys.argv[3]
+        password = sys.argv[4]
+
+    async with aiohttp.ClientSession() as session:
+        async with session.ws_connect(
+            "http://localhost:9000/socket.io/?EIO=4&transport=websocket"
+        ) as ws:
+            async for msg in ws:
+                if msg.type == aiohttp.WSMsgType.TEXT:
+                    typ = msg.data[0]
+                    data = msg.data[1:]
+
+                    # engine.io protocol (ref: https://github.com/socketio/engine.io-protocol)
+                    if typ == "2":
+                        # Ping, reply with pong.
+                        await ws.send_str("3")
+                    elif typ == "0":
+                        # Send an engine.io message containing a socket.io CONNECT packet.
+                        await ws.send_str("40")
+                    elif typ == "4":
+                        # A message from the server.
+                        typ = data[0]
+                        data = data[1:]
+
+                        # socket.io protocol (ref: https://github.com/socketio/socket.io-protocol)
+                        if typ == "2":
+                            # An event.
+                            data = json.loads(data)
+                            event = data[0]
+                            payload = None
+
+                            if len(data) > 1:
+                                payload = data[1]
+
+                            if event == "configuration":
+                                assert payload["public"] is public
+
+                                if hasThemes:
+                                    assert any(
+                                        [
+                                            theme["name"] == "thelounge-theme-solarized"
+                                            for theme in payload["themes"]
+                                        ]
+                                    )
+
+                                await ws.send_str("42" + json.dumps(["changelog"]))
+                            elif event == "auth:start":
+                                payload = [
+                                    "auth:perform",
+                                    {"user": user, "password": password},
+                                ]
+                                await ws.send_str("42" + json.dumps(payload))
+                            elif event == "auth:failed":
+                                raise Exception("authentication failed")
+                            elif event == "changelog":
+                                assert payload["packages"] is False
+
+                                break
+
+
+asyncio.run(main())
