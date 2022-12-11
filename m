From: "David Costa" <david@zarel.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] syncthing: define encryptionPasswordFiles option
Date: Sun, 11 Dec 2022 17:32:16 +0000
Message-ID: <205653.patch.029ae0c48087@nixpkgs.nixlore.dev>
In-Reply-To: <205653@nixpkgs.nixlore.dev>
References: <205653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205653/commits/029ae0c48087825594f8ccf18009dfdb0f2e5d57
X-GitHub-Login: zarelit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/syncthing.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
index adbb25ccb9b6..829a11407742 100644
--- a/nixos/modules/services/networking/syncthing.nix
+++ b/nixos/modules/services/networking/syncthing.nix
@@ -252,6 +252,20 @@ in {
               '';
             };
 
+            encryptionPasswordFiles = mkOption {
+              type = types.attrsOf types.path;
+              default = {};
+              description = mdDoc ''
+                The untrusted devices for this folder and the file that contains
+                the encryption password. Each device must be defined in the
+                [devices](#opt-services.syncthing.devices) option.
+                See https://docs.syncthing.net/users/untrusted.html
+              '';
+              example = {
+                bigbox = "/home/user/bigbox_shared_password";
+              };
+            };
+
             versioning = mkOption {
               default = null;
               description = mdDoc ''
