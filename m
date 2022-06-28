From: "talyz" <kim.lindberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] formats.toml: Handle secrets
Date: Tue, 28 Jun 2022 18:42:21 +0000
Message-ID: <179471.patch.df82c76be567@nixpkgs.nixlore.dev>
In-Reply-To: <179471@nixpkgs.nixlore.dev>
References: <179471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179471/commits/df82c76be56752d76311b5d4dafcd80fa1304182
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a new function to the TOML format, `configWithSecrets`.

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
 pkgs/pkgs-lib/formats.nix | 19 ++++++++++++++++++-
 1 file changed, 18 insertions(+), 1 deletion(-)

diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
index 506fcf7691f6..9ba933e6c890 100644
--- a/pkgs/pkgs-lib/formats.nix
+++ b/pkgs/pkgs-lib/formats.nix
@@ -329,7 +329,7 @@ rec {
     generate = name: value: pkgs.writeText name (lib.generators.toGitINI value);
   };
 
-  toml = {}: json {} // {
+  toml = {}@args: json args // {
     type = with lib.types; let
       valueType = oneOf [
         bool
@@ -352,6 +352,23 @@ rec {
       json2toml "$valuePath" "$out"
     '') {};
 
+    # Extract secrets from the settings and generate a script which
+    # performs the secret replacements.
+    configWithSecrets = path: config:
+      let
+        configWithSecretsJSON = (json args).configWithSecrets "${path}-tmp" config;
+      in
+      configWithSecretsJSON // {
+        creationScript = pkgs.writeScript "${path}-secrets-replacement.sh" ''
+          set -o errexit -o pipefail -o nounset -o errtrace
+          shopt -s inherit_errexit
+
+          umask u=rwx,g=,o=
+          ${configWithSecretsJSON.creationScript}
+          ${pkgs.remarshal}/bin/json2toml ${lib.escapeShellArgs [ "${path}-tmp" path ]}
+          rm "${path}-tmp"
+        '';
+      };
   };
 
   /* For configurations of Elixir project, like config.exs or runtime.exs
