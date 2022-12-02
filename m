From: "Geoffrey Huntley" <ghuntley@ghuntley.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] add noise
Date: Fri, 02 Dec 2022 22:42:19 +0000
Message-ID: <204191.patch.44d9c89faaa6@nixpkgs.nixlore.dev>
In-Reply-To: <204191@nixpkgs.nixlore.dev>
References: <204191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204191/commits/44d9c89faaa6d20be28c9cf7028317ab076d79ff
X-GitHub-Login: ghuntley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/headscale.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/nixos/modules/services/networking/headscale.nix b/nixos/modules/services/networking/headscale.nix
index 29dcb32cd341..3c8acfe2f42a 100644
--- a/nixos/modules/services/networking/headscale.nix
+++ b/nixos/modules/services/networking/headscale.nix
@@ -86,6 +86,14 @@ in
         '';
       };
 
+      NoisePrivateKeyFile = mkOption {
+        type = types.path;
+        default = "${dataDir}/noise_private.key";
+        description = lib.mdDoc ''
+          Path to Noise private key file, generated automatically if it does not exist.
+        '';
+      };
+
       derp = {
         urls = mkOption {
           type = types.listOf types.str;
@@ -370,6 +378,10 @@ in
       listen_addr = mkDefault "${cfg.address}:${toString cfg.port}";
 
       private_key_path = mkDefault cfg.privateKeyFile;
+      
+      noise = {
+        private_key_path = mkDefault cfg.NoiseprivateKeyFile;
+      };
 
       derp = {
         urls = mkDefault cfg.derp.urls;
