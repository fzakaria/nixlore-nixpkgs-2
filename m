From: "talyz" <kim.lindberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] formats.ini: Handle secrets
Date: Tue, 28 Jun 2022 18:42:22 +0000
Message-ID: <179471.patch.bfb95229728f@nixpkgs.nixlore.dev>
In-Reply-To: <179471@nixpkgs.nixlore.dev>
References: <179471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179471/commits/bfb95229728f14dec7baba7301b2490e04279099
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a new function to the INI format, `configWithSecrets`.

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
 lib/generators.nix        |  1 +
 pkgs/pkgs-lib/formats.nix | 33 +++++++++++++++++++++++++++++++--
 2 files changed, 32 insertions(+), 2 deletions(-)

diff --git a/lib/generators.nix b/lib/generators.nix
index 4357a0353398..11ced6312626 100644
--- a/lib/generators.nix
+++ b/lib/generators.nix
@@ -44,6 +44,7 @@ rec {
     # here it returns to "", which is even less of a good default
     else if false ==   v then "false"
     else if null  ==   v then "null"
+    else if lib.types.isSecret v then hashString "sha256" v._secret.path
     # if you have lists you probably want to replace this
     else if isList     v then err "lists" v
     # same as for lists, might want to replace
diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
index 9ba933e6c890..5a542ff1da1f 100644
--- a/pkgs/pkgs-lib/formats.nix
+++ b/pkgs/pkgs-lib/formats.nix
@@ -229,7 +229,7 @@ rec {
     ...
     }@args:
     assert !listsAsDuplicateKeys || listToValue == null;
-    {
+    rec {
 
     type = with lib.types; let
 
@@ -238,8 +238,9 @@ rec {
         int
         float
         str
+        secret
       ]) // {
-        description = "INI atom (null, bool, int, float or string)";
+        description = "INI atom (null, bool, int, float, string or secret)";
       };
 
       iniAtom =
@@ -267,6 +268,34 @@ rec {
           else value;
       in pkgs.writeText name (lib.generators.toINI (removeAttrs args ["listToValue"]) transformedValue);
 
+    # Extract secrets from the settings and generate a script which
+    # performs the secret replacements.
+    configWithSecrets = path: config:
+      let
+        secrets = lib.catAttrs "_secret" (lib.collect lib.isSecret config);
+        configFile = generate path config;
+        mkSecretReplacement = index: secret: ''
+          ${pkgs.replace-secret}/bin/replace-secret \
+             ${builtins.hashString "sha256" secret.path} \
+             ${if secret.type == "file-path" then
+                 ''<(echo "$CREDENTIALS_DIRECTORY/secret-${builtins.hashString "sha1" path}-${toString index}")''
+               else if secret.type == "file-content" || secret.type == "file-content-encrypted" then
+                 ''"$CREDENTIALS_DIRECTORY/secret-${builtins.hashString "sha1" path}-${toString index}"''
+               else throw "unrecognized secret type: ${secret.type}"} \
+             ${lib.escapeShellArg path}
+        '';
+      in
+        {
+          systemdServiceConfig = mkSystemdCredentials "secret-${builtins.hashString "sha1" path}" secrets;
+          creationScript = pkgs.writeScript "${path}-secrets-replacement.sh" ''
+            set -o errexit -o pipefail -o nounset -o errtrace
+            shopt -s inherit_errexit
+
+            umask u=rwx,g=,o=
+            cp ${configFile} ${path}
+            ${lib.concatStrings (lib.imap1 mkSecretReplacement secrets)}
+          '';
+        };
   };
 
   keyValue = {
