From: "Xinglu Chen" <public@yoctocell.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/privoxy: add missing "/" to "forward-socks5" option
Date: Sun, 28 Mar 2021 19:26:28 +0000
Message-ID: <117905.patch.273f5c38a358@nixpkgs.nixlore.dev>
In-Reply-To: <117905@nixpkgs.nixlore.dev>
References: <117905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117905/commits/273f5c38a358ce623234c5a9da904b3b1722835d
X-GitHub-Login: yoctocell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this, Privoxy will silently fail, meaning that no traffic
would be routed through Tor, giving users a false sense of privacy.
---
 nixos/modules/services/networking/privoxy.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/privoxy.nix b/nixos/modules/services/networking/privoxy.nix
index 7c22b7d09b9b..df818baa465d 100644
--- a/nixos/modules/services/networking/privoxy.nix
+++ b/nixos/modules/services/networking/privoxy.nix
@@ -242,7 +242,7 @@ in
           "default.action"
         ] ++ optional cfg.inspectHttps (toString inspectAction);
     } // (optionalAttrs cfg.enableTor {
-      forward-socks5 = "127.0.0.1:9063 .";
+      forward-socks5 = "/ 127.0.0.1:9063 .";
       toggle = true;
       enable-remote-toggle = false;
       enable-edit-actions = false;
