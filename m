From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/mattermost: update tests for both v5 and v6
Date: Sun, 02 Jan 2022 00:45:01 +0000
Message-ID: <153141.patch.23f60f86bbd8@nixpkgs.nixlore.dev>
In-Reply-To: <153141@nixpkgs.nixlore.dev>
References: <153141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153141/commits/23f60f86bbd83e565d2c770d078323a3cd465767
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/mattermost.nix | 45 +++++++++++++++++++++++++++++++-------
 1 file changed, 37 insertions(+), 8 deletions(-)

diff --git a/nixos/tests/mattermost.nix b/nixos/tests/mattermost.nix
index 49b418d9fff7..9af5fa55dddc 100644
--- a/nixos/tests/mattermost.nix
+++ b/nixos/tests/mattermost.nix
@@ -50,16 +50,29 @@ in
       mutableConfig = false;
       extraConfig.SupportSettings.HelpLink = "https://search.nixos.org";
     };
+    immutable_6 = makeMattermost {
+      package = pkgs.mattermost_6;
+      mutableConfig = false;
+      plugins = let
+        mattermostDemoPlugin = pkgs.fetchurl {
+          url = "https://github.com/mattermost/mattermost-plugin-demo/releases/download/v0.9.0/com.mattermost.demo-plugin-0.9.0.tar.gz";
+          sha256 = "1h4qi34gcxcx63z8wiqcf2aaywmvv8lys5g8gvsk13kkqhlmag25";
+        };
+      in [
+        mattermostDemoPlugin
+      ];
+      extraConfig.SupportSettings.HelpLink = "https://search.nixos.org";
+    };
   };
 
   testScript = let
-    expectConfig = jqExpression: pkgs.writeShellScript "expect-config" ''
+    expectConfig = pkg: jqExpression: pkgs.writeShellScript "expect-config" ''
       set -euo pipefail
       echo "Expecting config to match: "${lib.escapeShellArg jqExpression} >&2
       curl ${lib.escapeShellArg url} >/dev/null
       config="$(curl ${lib.escapeShellArg "${url}/api/v4/config/client?format=old"})"
       echo "Config: $(echo "$config" | ${pkgs.jq}/bin/jq)" >&2
-      [[ "$(echo "$config" | ${pkgs.jq}/bin/jq -r ${lib.escapeShellArg ".SiteName == $siteName and .Version == ($mattermostName / $sep)[-1] and (${jqExpression})"} --arg siteName ${lib.escapeShellArg siteName} --arg mattermostName ${lib.escapeShellArg pkgs.mattermost.name} --arg sep '-')" = "true" ]]
+      [[ "$(echo "$config" | ${pkgs.jq}/bin/jq -r ${lib.escapeShellArg ".SiteName == $siteName and .Version == ($mattermostName / $sep)[-1] and (${jqExpression})"} --arg siteName ${lib.escapeShellArg siteName} --arg mattermostName ${lib.escapeShellArg pkg.name} --arg sep '-')" = "true" ]]
     '';
 
     setConfig = jqExpression: pkgs.writeShellScript "set-config" ''
@@ -78,7 +91,7 @@ in
     mutable.wait_for_open_port(8065)
 
     # Get the initial config
-    mutable.succeed("${expectConfig ''.AboutLink == "https://nixos.org" and .HelpLink == "https://search.nixos.org"''}")
+    mutable.succeed("${expectConfig pkgs.mattermost ''.AboutLink == "https://nixos.org" and .HelpLink == "https://search.nixos.org"''}")
 
     # Edit the config
     mutable.succeed("${setConfig ''.SupportSettings.AboutLink = "https://mattermost.com"''}")
@@ -87,14 +100,14 @@ in
     mutable.wait_for_open_port(8065)
 
     # AboutLink and HelpLink should be changed
-    mutable.succeed("${expectConfig ''.AboutLink == "https://mattermost.com" and .HelpLink == "https://nixos.org/nixos/manual"''}")
+    mutable.succeed("${expectConfig pkgs.mattermost ''.AboutLink == "https://mattermost.com" and .HelpLink == "https://nixos.org/nixos/manual"''}")
 
     ## Mostly mutable node tests ##
     mostlyMutable.wait_for_unit("mattermost.service")
     mostlyMutable.wait_for_open_port(8065)
 
     # Get the initial config
-    mostlyMutable.succeed("${expectConfig ''.AboutLink == "https://nixos.org"''}")
+    mostlyMutable.succeed("${expectConfig pkgs.mattermost ''.AboutLink == "https://nixos.org"''}")
 
     # Edit the config
     mostlyMutable.succeed("${setConfig ''.SupportSettings.AboutLink = "https://mattermost.com"''}")
@@ -103,14 +116,14 @@ in
     mostlyMutable.wait_for_open_port(8065)
 
     # AboutLink should be overridden by NixOS configuration; HelpLink should be what we set above
-    mostlyMutable.succeed("${expectConfig ''.AboutLink == "https://nixos.org" and .HelpLink == "https://nixos.org/nixos/manual"''}")
+    mostlyMutable.succeed("${expectConfig pkgs.mattermost ''.AboutLink == "https://nixos.org" and .HelpLink == "https://nixos.org/nixos/manual"''}")
 
     ## Immutable node tests ##
     immutable.wait_for_unit("mattermost.service")
     immutable.wait_for_open_port(8065)
 
     # Get the initial config
-    immutable.succeed("${expectConfig ''.AboutLink == "https://nixos.org" and .HelpLink == "https://search.nixos.org"''}")
+    immutable.succeed("${expectConfig pkgs.mattermost ''.AboutLink == "https://nixos.org" and .HelpLink == "https://search.nixos.org"''}")
 
     # Edit the config
     immutable.succeed("${setConfig ''.SupportSettings.AboutLink = "https://mattermost.com"''}")
@@ -119,6 +132,22 @@ in
     immutable.wait_for_open_port(8065)
 
     # Our edits should be ignored on restart
-    immutable.succeed("${expectConfig ''.AboutLink == "https://nixos.org" and .HelpLink == "https://search.nixos.org"''}")
+    immutable.succeed("${expectConfig pkgs.mattermost ''.AboutLink == "https://nixos.org" and .HelpLink == "https://search.nixos.org"''}")
+
+    ## Immutable v6 node tests ##
+    immutable_6.wait_for_unit("mattermost.service")
+    immutable_6.wait_for_open_port(8065)
+
+    # Get the initial config
+    immutable_6.succeed("${expectConfig pkgs.mattermost_6 ''.AboutLink == "https://nixos.org" and .HelpLink == "https://search.nixos.org"''}")
+
+    # Edit the config
+    immutable_6.succeed("${setConfig ''.SupportSettings.AboutLink = "https://mattermost.com"''}")
+    immutable_6.succeed("${setConfig ''.SupportSettings.HelpLink = "https://nixos.org/nixos/manual"''}")
+    immutable_6.systemctl("restart mattermost.service")
+    immutable_6.wait_for_open_port(8065)
+
+    # Our edits should be ignored on restart
+    immutable_6.succeed("${expectConfig pkgs.mattermost_6 ''.AboutLink == "https://nixos.org" and .HelpLink == "https://search.nixos.org"''}")
   '';
 })
