From: "Izorkin" <izorkin@elven.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/nginx: add extraParameters to http3 protocol
Date: Sun, 21 Nov 2021 18:42:45 +0000
Message-ID: <146917.patch.2aebe58b02a2@nixpkgs.nixlore.dev>
In-Reply-To: <146917@nixpkgs.nixlore.dev>
References: <146917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146917/commits/2aebe58b02a238b088b0574a12c5851b2e54bf34
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-servers/nginx/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index c49e4d22cbf6..2cad5cf27217 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -260,6 +260,7 @@ let
           listen ${addr}:${toString port} http3 "
           + optionalString vhost.default "default_server "
           + optionalString vhost.reuseport "reuseport "
+          + optionalString (extraParameters != []) (concatStringsSep " " extraParameters)
           + ";" else "")
           + "
 
