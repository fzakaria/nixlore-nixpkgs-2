From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/{jitsi-meet,prosody}: Support authentication other than anonymous
Date: Fri, 31 Dec 2021 07:21:37 +0000
Message-ID: <152890.patch.87599f80610c@nixpkgs.nixlore.dev>
In-Reply-To: <152890@nixpkgs.nixlore.dev>
References: <152890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152890/commits/87599f80610c26b02ba755d96ca33dde67e09f75
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/prosody.nix  | 2 +-
 nixos/modules/services/web-apps/jitsi-meet.nix | 3 +--
 2 files changed, 2 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/networking/prosody.nix b/nixos/modules/services/networking/prosody.nix
index 42596ccfefd9..70600d76a633 100644
--- a/nixos/modules/services/networking/prosody.nix
+++ b/nixos/modules/services/networking/prosody.nix
@@ -687,7 +687,7 @@ in
       };
 
       authentication = mkOption {
-        type = types.enum [ "internal_plain" "internal_hashed" "cyrus" "anonymous" ];
+        type = types.str;
         default = "internal_hashed";
         example = "internal_plain";
         description = "Authentication mechanism used for logins.";
diff --git a/nixos/modules/services/web-apps/jitsi-meet.nix b/nixos/modules/services/web-apps/jitsi-meet.nix
index 2f1c4acec1e8..31e821936fe6 100644
--- a/nixos/modules/services/web-apps/jitsi-meet.nix
+++ b/nixos/modules/services/web-apps/jitsi-meet.nix
@@ -220,7 +220,6 @@ in
         enabled = true;
         domain = cfg.hostName;
         extraConfig = ''
-          authentication = "anonymous"
           c2s_require_encryption = false
           admins = { "focus@auth.${cfg.hostName}" }
           smacks_max_unacked_stanzas = 5
@@ -332,7 +331,7 @@ in
           proxyWebsockets = true;
         };
         locations."=/http-bind" = {
-          proxyPass = "http://localhost:5280/http-bind";
+          proxyPass = "http://127.0.0.1:5280/http-bind$is_args$args";
           extraConfig = ''
             proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
             proxy_set_header Host $host;
