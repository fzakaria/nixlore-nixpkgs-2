From: "talyz" <kim.lindberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] formats.json: Handle secrets
Date: Tue, 28 Jun 2022 18:42:19 +0000
Message-ID: <179471.patch.777a2cbf163a@nixpkgs.nixlore.dev>
In-Reply-To: <179471@nixpkgs.nixlore.dev>
References: <179471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179471/commits/777a2cbf163a3957735945360a627b8979f1459e
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a new function to the JSON format, `configWithSecrets`, and
document it as optional for all formats.

`configWithSecrets` automates secret handling for services which use
it. It takes the desired config output path and the Nix value to
export to JSON as inputs, and provides `LoadCredential`-attributes to
use in a systemd service as well as a script that should be run as
part of service start-up. The `LoadCredential`-attributes are used to
import the secret files to the service's credentials folder, so they
can be read without elevated privileges and, in the case of encrypted
credentials, are unencrypted during runtime. The script creates the
config file and performs the secret substitution when run and should
therefore be run as part of a service's ExecStartPre or ExecStart.
---
 pkgs/pkgs-lib/formats.nix | 119 +++++++++++++++++++++++++++++++++++++-
 1 file changed, 118 insertions(+), 1 deletion(-)

diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
index 13aada3681f7..fc8cf5b6fa33 100644
--- a/pkgs/pkgs-lib/formats.nix
+++ b/pkgs/pkgs-lib/formats.nix
@@ -1,4 +1,26 @@
 { lib, pkgs }:
+let
+  mkSystemdCredentials = baseName: secrets:
+    (builtins.foldl'
+      (state: secret:
+        {
+          credentials =
+            if secret.type == "file-content" || secret.type == "file-path" then {
+              LoadCredential = (state.credentials.LoadCredential or []) ++ [
+                "${baseName}-${toString state.count}:${secret.path}"
+              ];
+            }
+            else if secret.type == "file-content-encrypted" then {
+              LoadCredentialEncrypted = (state.credentials.LoadCredentialEncrypted or []) ++ [
+                "${baseName}-${toString state.count}:${secret.path}"
+              ];
+            }
+            else throw "unrecognized secret type: ${secret.type}";
+          count = state.count + 1;
+        })
+      { count = 1; credentials = {}; }
+      secrets).credentials;
+in
 rec {
 
   /*
@@ -27,6 +49,21 @@ rec {
       # A function for generating a file with a value of such a type
       generate = ...;
 
+      # configWithSecrets :: Path -> Config -> AttrSet
+      # Runtime secret substitution support for the format (optional).
+      # Takes the file's target path and the config to export, and
+      # returns an attribute set with two attributes:
+      # systemdServiceConfig and creationScript. systemdServiceConfig
+      # contains attributes to be merged into a systemd
+      # service's serviceConfig section, e.g. LoadCredential.
+      # creationScript is a script which creates the config at
+      # runtime, with the secrets substituted in, and should be run in
+      # the context of a systemd service.
+      configWithSecrets :: Path -> Config -> {
+        systemdServiceConfig = ...;
+        creationScript = ...;
+      }
+
     });
   */
 
@@ -34,7 +71,7 @@ rec {
   inherit (import ./formats/java-properties/default.nix { inherit lib pkgs; })
     javaProperties;
 
-  json = {}: {
+  json = {}: rec {
 
     type = with lib.types; let
       valueType = nullOr (oneOf [
@@ -43,6 +80,7 @@ rec {
         float
         str
         path
+        secret
         (attrsOf valueType)
         (listOf valueType)
       ]) // {
@@ -58,6 +96,85 @@ rec {
       jq . "$valuePath"> $out
     '') {};
 
+    configWithSecrets = path: config:
+      let /*
+        Recurse into a list or an attrset, searching for secrets, and
+        return an attrset where the names are the corresponding jq
+        path where the attrs were found and the values are the values
+        of the attrs.
+
+        Example:
+          getSecretsWithJqPrefix
+            {
+              example = [
+                {
+                  irrelevant = "not interesting";
+                }
+                {
+                  ignored = "ignored attr";
+                  relevant = {
+                    secret = lib.mkSecret "/path/to/secret";
+                  };
+                }
+              ];
+            }
+            -> { ".example[1].relevant.secret" = "/path/to/secret"; }   */
+        getSecretsWithJqPrefix = item:
+          let
+            escapeName = name: ''"${lib.replaceStrings [''"'' "\\"] [''\"'' "\\\\"] name}"'';
+            recurse = prefix: item:
+              if lib.isSecret item then
+                [ (lib.nameValuePair prefix item._secret) ]
+              else if builtins.isAttrs item then
+                lib.concatLists (
+                  lib.mapAttrsToList
+                    (name: value: recurse (prefix + "." + (escapeName name)) value)
+                    item
+                )
+              else if builtins.isList item then
+                lib.concatLists (
+                  lib.imap0
+                    (index: item: recurse (prefix + "[${toString index}]") item)
+                    item
+                )
+              else
+                [];
+          in lib.listToAttrs (recurse "" item);
+
+        secrets = getSecretsWithJqPrefix config;
+
+        mkSecretReplacement = index: name:
+          let
+            inherit (secrets.${name}) type;
+            credPath = "$CREDENTIALS_DIRECTORY/secret-${builtins.hashString "sha1" path}-${toString index}";
+          in
+          if type == "file-path" then ''
+            ${pkgs.jaq}/bin/jaq --rawfile secret <(echo -n ${credPath}) \
+                                ${lib.escapeShellArg "${name} = $secret"} \
+                                -i ${lib.escapeShellArg path}
+          ''
+          else if type == "file-content" || type == "file-content-encrypted" then ''
+            ${pkgs.jaq}/bin/jaq --rawfile secret ${credPath} \
+                                ${lib.escapeShellArg "${name} = $secret"} \
+                                -i ${lib.escapeShellArg path}
+          ''
+          else throw "unrecognized secret type: ${type}";
+
+        configFile = generate path config;
+      in
+      {
+        systemdServiceConfig = mkSystemdCredentials "secret-${builtins.hashString "sha1" path}" (builtins.attrValues secrets);
+        # Extract secrets from the settings and generate a script which
+        # creates the config file with the secrets substituted in.
+        creationScript = pkgs.writeScript "${path}-secrets-replacement.sh" ''
+          set -o errexit -o pipefail -o nounset -o errtrace
+          shopt -s inherit_errexit
+
+          umask u=rwx,g=,o=
+          cp ${configFile} ${lib.escapeShellArg path}
+          ${lib.concatStringsSep "\n" (lib.imap1 mkSecretReplacement (builtins.attrNames secrets))}
+        '';
+      };
   };
 
   yaml = {}: {
