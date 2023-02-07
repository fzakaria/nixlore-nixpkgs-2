From: "Robert Obryk" <robryk@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 093/100] nixos/firefox-syncserver: enable recommendedProxySettings
Date: Tue, 07 Feb 2023 15:35:17 +0000
Message-ID: <215140.patch.0a6dd02620e2@nixpkgs.nixlore.dev>
In-Reply-To: <215140@nixpkgs.nixlore.dev>
References: <215140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215140/commits/0a6dd02620e291bf2e88ac583b8ba56340e43ae6
X-GitHub-Login: simensen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The syncserver requires a Host header identical to the one provided by
the client.
---
 nixos/modules/services/networking/firefox-syncserver.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/services/networking/firefox-syncserver.nix b/nixos/modules/services/networking/firefox-syncserver.nix
index a06b9573a850..42924d7f6993 100644
--- a/nixos/modules/services/networking/firefox-syncserver.nix
+++ b/nixos/modules/services/networking/firefox-syncserver.nix
@@ -304,6 +304,10 @@ in
         forceSSL = cfg.singleNode.enableTLS;
         locations."/" = {
           proxyPass = "http://127.0.0.1:${toString cfg.settings.port}";
+          # We need to pass the Host header that matches the original Host header. Otherwise,
+          # Hawk authentication will fail (because it assumes that the client and server see
+          # the same value of the Host header).
+          recommendedProxySettings = true;
         };
       };
     };
