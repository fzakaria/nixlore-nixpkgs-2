From: "Bryan Richter" <b@chreekat.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/nginx: Extend acmeFallbackHost documentation
Date: Mon, 14 Nov 2022 09:55:54 +0000
Message-ID: <201159.patch.fd9eed5bf351@nixpkgs.nixlore.dev>
In-Reply-To: <201159@nixpkgs.nixlore.dev>
References: <201159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201159/commits/fd9eed5bf351ba90c754f2479a56455d101cb597
X-GitHub-Login: chreekat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This extra example would have saved me a lot of uncertainty and doubt.
---
 nixos/modules/services/web-servers/nginx/vhost-options.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/services/web-servers/nginx/vhost-options.nix b/nixos/modules/services/web-servers/nginx/vhost-options.nix
index ccf8804943ac..b708f5b3be5c 100644
--- a/nixos/modules/services/web-servers/nginx/vhost-options.nix
+++ b/nixos/modules/services/web-servers/nginx/vhost-options.nix
@@ -99,6 +99,10 @@ with lib;
       description = lib.mdDoc ''
         Host which to proxy requests to if acme challenge is not found. Useful
         if you want multiple hosts to be able to verify the same domain name.
+
+        For example, you could request certificates for the present domain with
+        an acme client that is running on another host, which you would specify
+        here.
       '';
     };
 
