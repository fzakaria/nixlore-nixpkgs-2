From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] nixos/thelounge: add ensureUsers option
Date: Wed, 26 Jan 2022 01:49:47 +0000
Message-ID: <156796.patch.9ae8b1300985@nixpkgs.nixlore.dev>
In-Reply-To: <156796@nixpkgs.nixlore.dev>
References: <156796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156796/commits/9ae8b13009850cb8552868a36c7e83750e9e3790
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../from_md/release-notes/rl-2205.section.xml |   7 ++
 .../manual/release-notes/rl-2205.section.md   |   2 +
 .../modules/services/networking/thelounge.nix |  78 +++++++++++-
 nixos/tests/thelounge.nix                     | 117 +++++++++++++++---
 4 files changed, 189 insertions(+), 15 deletions(-)

diff --git a/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
index e99f786b33ce..7cad6796269f 100644
--- a/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
+++ b/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
@@ -718,6 +718,13 @@
           <literal>pkgs.theLoungePlugins.themes</literal>.
         </para>
       </listitem>
+      <listitem>
+        <para>
+          The option <literal>services.thelounge.ensureUsers</literal>
+          has been added to allow ensuring that users exist for The
+          Lounge.
+        </para>
+      </listitem>
       <listitem>
         <para>
           The <literal>firmwareLinuxNonfree</literal> package has been
diff --git a/nixos/doc/manual/release-notes/rl-2205.section.md b/nixos/doc/manual/release-notes/rl-2205.section.md
index a8b717c6f846..047d495d7adc 100644
--- a/nixos/doc/manual/release-notes/rl-2205.section.md
+++ b/nixos/doc/manual/release-notes/rl-2205.section.md
@@ -241,6 +241,8 @@ In addition to numerous new and upgraded packages, this release has the followin
 
 - The option `services.thelounge.plugins` has been added to allow installing plugins for The Lounge. Plugins can be found in `pkgs.theLoungePlugins.plugins` and `pkgs.theLoungePlugins.themes`.
 
+- The option `services.thelounge.ensureUsers` has been added to allow ensuring that users exist for The Lounge.
+
 - The `firmwareLinuxNonfree` package has been renamed to `linux-firmware`.
 
 - The `services.mbpfan` module was converted to a [RFC 0042](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md) configuration.
diff --git a/nixos/modules/services/networking/thelounge.nix b/nixos/modules/services/networking/thelounge.nix
index a5118fd8b339..782cad1f641a 100644
--- a/nixos/modules/services/networking/thelounge.nix
+++ b/nixos/modules/services/networking/thelounge.nix
@@ -18,6 +18,33 @@ let
     ln -s ${pkg}/lib/node_modules/${getName pkg} $out/node_modules/${getName pkg}
     '') cfg.plugins}
   '';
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
 in
 {
   imports = [ (mkRemovedOptionModule [ "services" "thelounge" "private" ] "The option was renamed to `services.thelounge.public` to follow upstream changes.") ];
@@ -74,9 +101,32 @@ in
         <literal>pkgs.theLoungePlugins.plugins</literal> and <literal>pkgs.theLoungePlugins.themes</literal>.
       '';
     };
+
+    ensureUsers = mkOption {
+      default = { };
+      type = types.attrsOf (types.submodule userOptions);
+      example = literalExpression ''
+        john = {
+          password = "$2b$05$fK.qf8vOxvOeSA4D3W0znOhkASuXTceypm6uwqPkrAHh7bWaji7U2";
+        };
+      '';
+      description = ''
+        Ensures that the specified users exist. If one does not, a user with the specified options will be created.
+        This option will not delete or update existing users.
+      '';
+    };
   };
 
   config = mkIf cfg.enable {
+    assertions = mapAttrsToList
+      (name: user:
+        {
+          assertion = (user.hashedPassword != null && user.hashedPasswordFile == null) || (user.hashedPasswordFile != null && user.hashedPassword == null);
+          message = "Exactly one of services.thelounge.ensureUsers.${name}.hashedPassword or services.thelounge.ensureUsers.${name}.hashedPasswordFile must be set.";
+        }
+      )
+      cfg.ensureUsers;
+
     users.users.thelounge = {
       description = "The Lounge service user";
       group = "thelounge";
@@ -88,7 +138,33 @@ in
     systemd.services.thelounge = {
       description = "The Lounge web IRC client";
       wantedBy = [ "multi-user.target" ];
-      preStart = "ln -sf ${pkgs.writeText "config.js" configJsData} ${dataDir}/config.js";
+      preStart = ''
+        set -o errexit -o pipefail -o nounset -o errtrace
+        shopt -s inherit_errexit
+
+        ln -sf ${pkgs.writeText "config.js" configJsData} ${dataDir}/config.js
+
+        mkdir ${dataDir}/users
+
+        ${concatStrings (mapAttrsToList (user: options:
+          let
+            path = "${dataDir}/users/${user}.json";
+          in
+          ''
+            if [ ! -e ${path} ]; then
+              ${if options.hashedPassword != null then ''
+                PASSWORD=${escapeShellArg options.hashedPassword}
+              '' else ''
+                PASSWORD="$(<${escapeShellArg options.hashedPasswordFile})"
+              ''}
+
+              export PASSWORD
+
+              ${pkgs.jq}/bin/jq --null-input \
+                '{password: $ENV.PASSWORD, log: ${if options.enableLogging then "true" else "false"}}' > ${path}
+            fi
+          '') cfg.ensureUsers)}
+      '';
       environment.THELOUNGE_PACKAGES = mkIf (cfg.plugins != [ ]) "${plugins}";
       serviceConfig = {
         User = "thelounge";
diff --git a/nixos/tests/thelounge.nix b/nixos/tests/thelounge.nix
index e9b85685bf2d..f1b2584fa9bf 100644
--- a/nixos/tests/thelounge.nix
+++ b/nixos/tests/thelounge.nix
@@ -1,19 +1,108 @@
 import ./make-test-python.nix {
-  nodes = {
-    private = { config, pkgs, ... }: {
-      services.thelounge = {
-        enable = true;
-        plugins = [ pkgs.theLoungePlugins.themes.solarized ];
+  nodes =
+    let
+      mkTestRunner =
+        cfg: pkgs: pkgs.writers.writePython3Bin "test-runner"
+          {
+            libraries = [ pkgs.python3Packages.aiohttp ];
+            flakeIgnore = [ "E271" "E303" "E501" "W293" ];
+          }
+          ''
+            import aiohttp
+            import asyncio
+            import json
+            import sys
+
+
+            async def main():
+                user = None
+                password = None
+
+                if len(sys.argv) > 2:
+                    user = sys.argv[1]
+                    password = sys.argv[2]
+
+                async with aiohttp.ClientSession() as session:
+                    async with session.ws_connect("http://localhost:9000/socket.io/?EIO=4&transport=websocket") as ws:
+                        async for msg in ws:
+                            if msg.type == aiohttp.WSMsgType.TEXT:
+                                typ = msg.data[0]
+                                data = msg.data[1:]
+
+                                if typ == "2":
+                                    await ws.send_str("3")
+                                elif typ == "0":
+                                    await ws.send_str("40")
+                                elif typ == "4":
+                                    typ = data[0]
+                                    data = data[1:]
+
+                                    if typ == "2":
+                                        data = json.loads(data)
+                                        event = data[0]
+                                        payload = None
+
+                                        if len(data) > 1:
+                                            payload = data[1]
+
+                                        if event == "configuration":
+                                            assert ${pkgs.lib.optionalString (!cfg.public) "not"} payload["public"]
+
+                                            ${pkgs.lib.optionalString ((builtins.length cfg.plugins) > 0) ''
+                                              assert any([theme["name"] == "thelounge-theme-solarized" for theme in payload["themes"]])
+                                            ''}
+
+                                            break
+                                        elif event == "auth:start":
+                                            payload = ["auth:perform", {"user": user, "password": password}]
+                                            await ws.send_str("42" + json.dumps(payload))
+
+
+            asyncio.run(main())
+          '';
+    in
+    {
+      private = { config, pkgs, ... }: {
+        services.thelounge = {
+          enable = true;
+          plugins = [ pkgs.theLoungePlugins.themes.solarized ];
+          ensureUsers = {
+            john = {
+              hashedPassword = "$2b$11$SqnMvKNEERan67wC9pQZX.MnCX2yXsTjh/EM0RLwhuZWq.Y/rGFLu"; # password123
+            };
+            jane =
+              let
+                file = pkgs.writeTextFile {
+                  name = "jane-password";
+                  text = config.services.thelounge.ensureUsers.john.hashedPassword;
+                };
+              in
+              {
+                hashedPasswordFile = "${file}";
+              };
+          };
+        };
+
+        environment.systemPackages =
+          let
+            testRunner = mkTestRunner config.services.thelounge pkgs;
+          in
+          [ testRunner ];
       };
-    };
 
-    public = { config, pkgs, ... }: {
-      services.thelounge = {
-        enable = true;
-        public = true;
+      public = { config, pkgs, ... }: {
+        services.thelounge = {
+          enable = true;
+          public = true;
+        };
+
+        environment.systemPackages =
+          let
+            testRunner = mkTestRunner config.services.thelounge pkgs;
+          in
+          [ testRunner ];
       };
     };
-  };
 
   testScript = ''
     start_all()
@@ -22,8 +111,8 @@ import ./make-test-python.nix {
       machine.wait_for_unit("thelounge.service")
       machine.wait_for_open_port(9000)
 
-    private.wait_until_succeeds("journalctl -u thelounge.service | grep thelounge-theme-solarized")
-    private.wait_until_succeeds("journalctl -u thelounge.service | grep 'in private mode'")
-    public.wait_until_succeeds("journalctl -u thelounge.service | grep 'in public mode'")
+    public.succeed("PYTHONUNBUFFERED=1 test-runner")
+    private.succeed("PYTHONUNBUFFERED=1 test-runner john password123")
+    private.succeed("PYTHONUNBUFFERED=1 test-runner jane password123")
   '';
 }
