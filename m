From: "Mac Chaffee" <me@macchaffee.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] security/acme: Fix listenHTTP bug with IPv6 addresses
Date: Mon, 15 May 2023 00:36:09 +0000
Message-ID: <231954.patch.33b15fdce01f@nixpkgs.nixlore.dev>
In-Reply-To: <231954@nixpkgs.nixlore.dev>
References: <231954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231954/commits/33b15fdce01f528cba388d1e023f04491c0879b3
X-GitHub-Login: mac-chaffee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/acme/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/security/acme/default.nix b/nixos/modules/security/acme/default.nix
index ea94b54312cf..8aee71c864d0 100644
--- a/nixos/modules/security/acme/default.nix
+++ b/nixos/modules/security/acme/default.nix
@@ -323,7 +323,7 @@ let
             }
           fi
         '');
-      } // optionalAttrs (data.listenHTTP != null && toInt (elemAt (splitString ":" data.listenHTTP) 1) < 1024) {
+      } // optionalAttrs (data.listenHTTP != null && toInt (last (splitString ":" data.listenHTTP)) < 1024) {
         CapabilityBoundingSet = [ "CAP_NET_BIND_SERVICE" ];
         AmbientCapabilities = [ "CAP_NET_BIND_SERVICE" ];
       };
