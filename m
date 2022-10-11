From: "sohalt" <sohalt@sohalt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/caddy: CAP_NET_BIND_SERVICE for privileged ports
Date: Tue, 11 Oct 2022 13:07:24 +0000
Message-ID: <195524.patch.c358908bb0fc@nixpkgs.nixlore.dev>
In-Reply-To: <195524@nixpkgs.nixlore.dev>
References: <195524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195524/commits/c358908bb0fc39d84da8c79fb1fb2cac2a94070a
X-GitHub-Login: Sohalt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-servers/caddy/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/web-servers/caddy/default.nix b/nixos/modules/services/web-servers/caddy/default.nix
index 2b8c6f2e308b..f9bc47e99e1a 100644
--- a/nixos/modules/services/web-servers/caddy/default.nix
+++ b/nixos/modules/services/web-servers/caddy/default.nix
@@ -314,6 +314,7 @@ in
         NoNewPrivileges = true;
         PrivateDevices = true;
         ProtectHome = true;
+        AmbientCapabilities = "CAP_NET_BIND_SERVICE";
       };
     };
 
