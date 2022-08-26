From: "pennae" <github@quasiparticle.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/firefox-syncserver: remove extra add_header
Date: Fri, 26 Aug 2022 17:56:57 +0000
Message-ID: <188412.patch.9278583fab48@nixpkgs.nixlore.dev>
In-Reply-To: <188412@nixpkgs.nixlore.dev>
References: <188412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188412/commits/9278583fab48fa99dd0939b8faa2d72cf3fb268a
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

syncstorage-rs sets this header starting with 0.12.3.
---
 nixos/modules/services/networking/firefox-syncserver.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/nixos/modules/services/networking/firefox-syncserver.nix b/nixos/modules/services/networking/firefox-syncserver.nix
index d3468fe1c464..d7d5df59a4eb 100644
--- a/nixos/modules/services/networking/firefox-syncserver.nix
+++ b/nixos/modules/services/networking/firefox-syncserver.nix
@@ -313,10 +313,6 @@ in
         forceSSL = cfg.singleNode.enableTLS;
         locations."/" = {
           proxyPass = "http://127.0.0.1:${toString cfg.settings.port}";
-          # source mentions that this header should be set
-          extraConfig = ''
-            add_header X-Content-Type-Options nosniff;
-          '';
         };
       };
     };
