From: "pennae" <github@quasiparticle.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/firefox-syncserver: proxyPass singleNode to 127.0.0.1
Date: Fri, 26 Aug 2022 17:56:56 +0000
Message-ID: <188412.patch.3237a1990eb9@nixpkgs.nixlore.dev>
In-Reply-To: <188412@nixpkgs.nixlore.dev>
References: <188412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188412/commits/3237a1990eb96789dbe409814b9389b469ac96ba
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

syncstorage-rs does not listen on ::1 unless explicitly configured.
---
 nixos/modules/services/networking/firefox-syncserver.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/firefox-syncserver.nix b/nixos/modules/services/networking/firefox-syncserver.nix
index 52ed1c361537..d3468fe1c464 100644
--- a/nixos/modules/services/networking/firefox-syncserver.nix
+++ b/nixos/modules/services/networking/firefox-syncserver.nix
@@ -312,7 +312,7 @@ in
         enableACME = cfg.singleNode.enableTLS;
         forceSSL = cfg.singleNode.enableTLS;
         locations."/" = {
-          proxyPass = "http://localhost:${toString cfg.settings.port}";
+          proxyPass = "http://127.0.0.1:${toString cfg.settings.port}";
           # source mentions that this header should be set
           extraConfig = ''
             add_header X-Content-Type-Options nosniff;
