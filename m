From: "David Terry" <me@xwvvvvwx.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tor: allow onion only clients
Date: Fri, 25 Sep 2020 21:18:11 +0000
Message-ID: <98801.patch.c4b1f21d02a1@nixpkgs.nixlore.dev>
In-Reply-To: <98801@nixpkgs.nixlore.dev>
References: <98801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98801/commits/c4b1f21d02a1f6af69ae0083cb81f663cd85d49c
X-GitHub-Login: d-xo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/tor.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/security/tor.nix b/nixos/modules/services/security/tor.nix
index 38dc378887a8..0a30497064e1 100644
--- a/nixos/modules/services/security/tor.nix
+++ b/nixos/modules/services/security/tor.nix
@@ -43,8 +43,8 @@ let
   ''
   # Client connection config
   + optionalString cfg.client.enable ''
-    SOCKSPort ${cfg.client.socksListenAddress} ${toString cfg.client.socksIsolationOptions}
-    SOCKSPort ${cfg.client.socksListenAddressFaster}
+    SOCKSPort ${cfg.client.socksListenAddress} ${optionalString cfg.client.onionOnly "OnionTrafficOnly"} ${toString cfg.client.socksIsolationOptions}
+    SOCKSPort ${cfg.client.socksListenAddressFaster} ${optionalString cfg.client.onionOnly "OnionTrafficOnly"}
     ${opt "SocksPolicy" cfg.client.socksPolicy}
 
     ${optionalString cfg.client.transparentProxy.enable ''
@@ -222,6 +222,12 @@ in
           '';
         };
 
+        onionOnly = mkOption {
+          type = types.bool;
+          default = false;
+          description = "Tell the tor client to only connect to .onion addresses in response to SOCKS5 requests";
+        };
+
         socksIsolationOptions = mkOption (isolationOptions // {
           default = ["IsolateDestAddr"];
         });
