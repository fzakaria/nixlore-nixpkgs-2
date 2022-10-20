From: "Dave Nicponski" <dave.nicponski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update default.nix
Date: Thu, 20 Oct 2022 14:39:39 +0000
Message-ID: <196939.patch.3d457386bc18@nixpkgs.nixlore.dev>
In-Reply-To: <196939@nixpkgs.nixlore.dev>
References: <196939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196939/commits/3d457386bc18a3b06390158a59be15220f75e6cc
X-GitHub-Login: virusdave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add source attribution to comment.
---
 nixos/modules/services/web-servers/nginx/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index eca6f3f50ee6..12063ce3e5ef 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -348,8 +348,10 @@ let
         # The acme-challenge location doesn't need to be added if we are not using any automated
         # certificate provisioning and can also be omitted when we use a certificate obtained via a DNS-01 challenge
         acmeLocation = optionalString (vhost.enableACME || (vhost.useACMEHost != null && config.security.acme.certs.${vhost.useACMEHost}.dnsProvider == null)) ''
+          # See https://gist.github.com/mingderwang/bdf30ead416c9dc0b29710f864c88517 for source of this block
           # Hide /acme-challenge subdirectory and return 404 on all requests.
           # It is somewhat more secure than letting Nginx return 403.
+          # Ending slash is important!
           location = /.well-known/acme-challenge/ {
             return 404;
           }
