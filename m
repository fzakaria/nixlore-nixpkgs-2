From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/caddy: set extraDomainNames for acme
Date: Mon, 26 Jun 2023 18:38:00 +0000
Message-ID: <239982.patch.cf3c118d1db2@nixpkgs.nixlore.dev>
In-Reply-To: <239982@nixpkgs.nixlore.dev>
References: <239982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239982/commits/cf3c118d1db2ce96b2a40a7a263a17657511147b
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-servers/caddy/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-servers/caddy/default.nix b/nixos/modules/services/web-servers/caddy/default.nix
index 70715a237250..697e5a775e6d 100644
--- a/nixos/modules/services/web-servers/caddy/default.nix
+++ b/nixos/modules/services/web-servers/caddy/default.nix
@@ -346,10 +346,11 @@ in
 
     security.acme.certs =
       let
-        certCfg = map (useACMEHost: nameValuePair useACMEHost {
+        certCfg = map (hostOpts: nameValuePair hostOpts.useACMEHost {
+          extraDomainNames = hostOpts.serverAliases;
           group = mkDefault cfg.group;
           reloadServices = [ "caddy.service" ];
-        }) acmeHosts;
+        }) acmeVHosts;
       in
         listToAttrs certCfg;
 
