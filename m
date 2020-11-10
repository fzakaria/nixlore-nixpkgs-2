From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nextcloud: add extraConfig
Date: Tue, 10 Nov 2020 16:22:18 +0000
Message-ID: <103323.patch.6cc7c3823883@nixpkgs.nixlore.dev>
In-Reply-To: <103323@nixpkgs.nixlore.dev>
References: <103323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103323/commits/6cc7c3823883e68fcba8a1a4fbe581e0674608c9
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/nextcloud.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
index 53c2ab76fdfa..e696403cc264 100644
--- a/nixos/modules/services/web-apps/nextcloud.nix
+++ b/nixos/modules/services/web-apps/nextcloud.nix
@@ -263,6 +263,14 @@ in {
           may be served via HTTPS.
         '';
       };
+
+      extraConfig = mkOption {
+        type = types.nullOr types.lines;
+        default = null;
+        description = ''
+          Extra text to append to nextcloud override config options.
+        '';
+      };
     };
 
     caching = {
@@ -420,6 +428,7 @@ in {
               'dbtype' => '${c.dbtype}',
               'trusted_domains' => ${writePhpArrary ([ cfg.hostName ] ++ c.extraTrustedDomains)},
               'trusted_proxies' => ${writePhpArrary (c.trustedProxies)},
+              ${optionalString (c.extraConfig != null) c.extraConfig}
             ];
           '';
           occInstallCmd = let
