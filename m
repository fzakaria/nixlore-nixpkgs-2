From: "tim-tx" <tim-tx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] dendrite: Add defaults for private_key and server_name, autogenerate private_key
Date: Mon, 10 Oct 2022 15:08:50 +0000
Message-ID: <195376.patch.3b975e864576@nixpkgs.nixlore.dev>
In-Reply-To: <195376@nixpkgs.nixlore.dev>
References: <195376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195376/commits/3b975e8645769a608576c39e2c67abd1bae6dd68
X-GitHub-Login: tim-tx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/matrix/dendrite.nix | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/matrix/dendrite.nix b/nixos/modules/services/matrix/dendrite.nix
index 7786cd36481e..27a350cc6aa6 100644
--- a/nixos/modules/services/matrix/dendrite.nix
+++ b/nixos/modules/services/matrix/dendrite.nix
@@ -91,6 +91,7 @@ in
           server_name = lib.mkOption {
             type = lib.types.str;
             example = "example.com";
+            default = "localhost";
             description = lib.mdDoc ''
               The domain name of the server, with optional explicit port.
               This is used by remote servers to connect to this server.
@@ -102,6 +103,7 @@ in
               lib.types.path
               (lib.types.strMatching "^\\$CREDENTIALS_DIRECTORY/.+");
             example = "$CREDENTIALS_DIRECTORY/private_key";
+            default = "${workingDir}/matrix_key.pem";
             description = lib.mdDoc ''
               The path to the signing private key file, used to sign
               requests and events.
@@ -320,6 +322,14 @@ in
         "network.target"
       ];
       wantedBy = [ "multi-user.target" ];
+      preStart = ''
+        ${pkgs.envsubst}/bin/envsubst \
+          -i ${configurationYaml} \
+          -o /run/dendrite/dendrite.yaml
+        if ! [ -s "${cfg.settings.global.private_key}" ]; then
+          ${pkgs.dendrite}/bin/generate-keys --private-key ${cfg.settings.global.private_key}
+        fi
+      '';
       serviceConfig = {
         Type = "simple";
         DynamicUser = true;
@@ -330,11 +340,6 @@ in
         LimitNOFILE = 65535;
         EnvironmentFile = lib.mkIf (cfg.environmentFile != null) cfg.environmentFile;
         LoadCredential = cfg.loadCredential;
-        ExecStartPre = ''
-          ${pkgs.envsubst}/bin/envsubst \
-            -i ${configurationYaml} \
-            -o /run/dendrite/dendrite.yaml
-        '';
         ExecStart = lib.strings.concatStringsSep " " ([
           "${pkgs.dendrite}/bin/dendrite-monolith-server"
           "--config /run/dendrite/dendrite.yaml"
