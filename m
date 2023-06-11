From: "Alexander Fuchs" <alex.fu27@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/mautrix-telegram: fix read-only file system errors
Date: Sun, 11 Jun 2023 17:45:04 +0000
Message-ID: <237224.patch.73d93f4d1199@nixpkgs.nixlore.dev>
In-Reply-To: <237224@nixpkgs.nixlore.dev>
References: <237224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237224/commits/73d93f4d11998c226bd8703012ea1f117d6534c8
X-GitHub-Login: alex-fu27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The --no-update flag will tell mautrix-telegram to not try to overwrite the config file which is in the nix store. However, mautrix-telegram --generate-registration will ignore this flag, so we will use a workaround.
---
 nixos/modules/services/matrix/mautrix-telegram.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/matrix/mautrix-telegram.nix b/nixos/modules/services/matrix/mautrix-telegram.nix
index b64cc71d9873..aa5f9628464d 100644
--- a/nixos/modules/services/matrix/mautrix-telegram.nix
+++ b/nixos/modules/services/matrix/mautrix-telegram.nix
@@ -7,8 +7,9 @@ let
   registrationFile = "${dataDir}/telegram-registration.yaml";
   cfg = config.services.mautrix-telegram;
   settingsFormat = pkgs.formats.json {};
+  settingsFileSuffix = "mautrix-telegram-config.json";
   settingsFile =
-    settingsFormat.generate "mautrix-telegram-config.json" cfg.settings;
+    settingsFormat.generate settingsFileSuffix cfg.settings;
 
 in {
   options = {
@@ -154,10 +155,14 @@ in {
       preStart = ''
         # generate the appservice's registration file if absent
         if [ ! -f '${registrationFile}' ]; then
+          # mautrix-telegram --generate-registration will ouput an error if the config file or its directory is read-only
+          tmp_conf=$(mktemp --suffix "${settingsFileSuffix}")
+          trap 'rm "$tmp_conf"' EXIT
+          cat "${settingsFile}" > "$tmp_conf"
           ${pkgs.mautrix-telegram}/bin/mautrix-telegram \
             --generate-registration \
             --base-config='${pkgs.mautrix-telegram}/${pkgs.mautrix-telegram.pythonModule.sitePackages}/mautrix_telegram/example-config.yaml' \
-            --config='${settingsFile}' \
+            --config="$tmp_conf" \
             --registration='${registrationFile}'
         fi
       '' + lib.optionalString (pkgs.mautrix-telegram ? alembic) ''
@@ -184,6 +189,7 @@ in {
 
         ExecStart = ''
           ${pkgs.mautrix-telegram}/bin/mautrix-telegram \
+            --no-update \
             --config='${settingsFile}'
         '';
       };
