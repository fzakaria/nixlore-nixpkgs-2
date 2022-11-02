From: "Luca Fulchir" <luca@fulchir.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Dendrite: fix nonstandard base_path usage
Date: Wed, 02 Nov 2022 23:03:04 +0000
Message-ID: <199247.patch.88b9d57d8bc2@nixpkgs.nixlore.dev>
In-Reply-To: <199247@nixpkgs.nixlore.dev>
References: <199247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199247/commits/88b9d57d8bc2e1a49995f67b22056353b9429694
X-GitHub-Login: LucaFulchir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Systemd sets `ProtectSystem=strict` which maskes the filesystem RO
to the unit. The default upload dir path is whitelisted in
`WorkingDirectory`. Whitelist any custom upload path the user provides

Signed-off-by: Luca Fulchir <luca@fulchir.it>
---
 nixos/modules/services/matrix/dendrite.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/matrix/dendrite.nix b/nixos/modules/services/matrix/dendrite.nix
index 33c1848a6362..d08da9eda054 100644
--- a/nixos/modules/services/matrix/dendrite.nix
+++ b/nixos/modules/services/matrix/dendrite.nix
@@ -4,6 +4,7 @@ let
   settingsFormat = pkgs.formats.yaml { };
   configurationYaml = settingsFormat.generate "dendrite.yaml" cfg.settings;
   workingDir = "/var/lib/dendrite";
+  mediaStore = "${workingDir}/media_store";
 in
 {
   options.services.dendrite = {
@@ -177,7 +178,7 @@ in
           };
           base_path = lib.mkOption {
             type = lib.types.str;
-            default = "${workingDir}/media_store";
+            default = "${mediaStore}";
             description = lib.mdDoc ''
               Storage path for uploaded media.
             '';
@@ -289,6 +290,8 @@ in
         DynamicUser = true;
         StateDirectory = "dendrite";
         WorkingDirectory = workingDir;
+        ReadWritePaths = lib.mkIf (cfg.settings.media_api.base_path != mediaStore)
+          [ cfg.settings.media_api.base_path ];
         RuntimeDirectory = "dendrite";
         RuntimeDirectoryMode = "0700";
         LimitNOFILE = 65535;
