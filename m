From: "tirex" <tirexgta@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] headscale: fix tls challengeType enum possible values
Date: Wed, 10 Aug 2022 01:13:46 +0000
Message-ID: <185856.patch.8f9ef1c30eb2@nixpkgs.nixlore.dev>
In-Reply-To: <185856@nixpkgs.nixlore.dev>
References: <185856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185856/commits/8f9ef1c30eb211a7cee99b8621d6cff4980fbd79
X-GitHub-Login: RealTirex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/headscale.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/headscale.nix b/nixos/modules/services/networking/headscale.nix
index f7141de97b5e..ab07e7c14b8c 100644
--- a/nixos/modules/services/networking/headscale.nix
+++ b/nixos/modules/services/networking/headscale.nix
@@ -286,11 +286,11 @@ in
             '';
           };
           challengeType = mkOption {
-            type = types.enum [ "TLS_ALPN-01" "HTTP-01" ];
+            type = types.enum [ "TLS-ALPN-01" "HTTP-01" ];
             default = "HTTP-01";
             description = lib.mdDoc ''
               Type of ACME challenge to use, currently supported types:
-              `HTTP-01` or `TLS_ALPN-01`.
+              `HTTP-01` or `TLS-ALPN-01`.
             '';
           };
           httpListen = mkOption {
