From: "Cole Mickens" <cole.mickens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tor: hidden services can bring-their-own-key
Date: Sat, 25 Jul 2020 08:38:07 +0000
Message-ID: <93804.patch.e9f7c40d364b@nixpkgs.nixlore.dev>
In-Reply-To: <93804@nixpkgs.nixlore.dev>
References: <93804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93804/commits/e9f7c40d364b01e7fc83c92f4e594ca936c49bb5
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/tor.nix | 24 +++++++++++++++++++++++-
 1 file changed, 23 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/security/tor.nix b/nixos/modules/services/security/tor.nix
index b33e905c67de..864b5c3f5aa8 100644
--- a/nixos/modules/services/security/tor.nix
+++ b/nixos/modules/services/security/tor.nix
@@ -29,6 +29,16 @@ let
     description = "Tor isolation options";
   };
 
+  tor-boot-script = pkgs.writeShellScript "torboot" (concatStrings (flip mapAttrsToList cfg.hiddenServices (n: v:
+    if v.keyPath == null then "" else ''
+      set -e
+      rm -rf "${torDirectory}/onion/${v.name}"
+      mkdir -p "${torDirectory}/onion/${v.name}"
+      cp "${v.keyPath}" "${torDirectory}/onion/${v.name}/hs_ed25519_secret_key"
+      chown -R ${toString config.ids.uids.tor}:${toString config.ids.gids.tor} "${torDirectory}/onion/${v.name}"
+      chmod 700 "${torDirectory}/onion/${v.name}"
+    ''))
+  );
 
   torRc = ''
     User tor
@@ -613,6 +623,15 @@ in
                '';
              };
 
+             keyPath = mkOption {
+               type = types.nullOr types.str;
+               description = ''
+                 Path to the private key to import for this tor hidden service.
+
+                 This will be copied to the ${torDirectory}/onion/${name}.
+               '';
+             };
+
              map = mkOption {
                default = [];
                description = "Port mapping for this hidden service.";
@@ -749,7 +768,10 @@ in
         serviceConfig =
           { Type         = "simple";
             # Translated from the upstream contrib/dist/tor.service.in
-            ExecStartPre = "${pkgs.tor}/bin/tor -f ${torRcFile} --verify-config";
+            ExecStartPre = [
+              tor-boot-script
+              "${pkgs.tor}/bin/tor -f ${torRcFile} --verify-config"
+            ];
             ExecStart    = "${pkgs.tor}/bin/tor -f ${torRcFile}";
             ExecReload   = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
             KillSignal   = "SIGINT";
