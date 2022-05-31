From: =?utf-8?q?Paul_T=C3=B6tterman?= <paul.totterman@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cloudflared: isn't broken after all
Date: Tue, 31 May 2022 13:32:30 +0000
Message-ID: <175606.patch.05135c973d03@nixpkgs.nixlore.dev>
In-Reply-To: <175606@nixpkgs.nixlore.dev>
References: <175606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175606/commits/05135c973d03f1bbc645ced9da2804a7d99afe76
X-GitHub-Login: ptman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Flaky tests resulted in broken status. Rebuilt fine.
---
 pkgs/applications/networking/cloudflared/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/networking/cloudflared/default.nix b/pkgs/applications/networking/cloudflared/default.nix
index ba8fa08386e4..4990d008c276 100644
--- a/pkgs/applications/networking/cloudflared/default.nix
+++ b/pkgs/applications/networking/cloudflared/default.nix
@@ -29,7 +29,6 @@ buildGoModule rec {
   doCheck = !stdenv.isDarwin;
 
   meta = with lib; {
-    broken = (stdenv.isLinux && stdenv.isAarch64);
     description = "CloudFlare Tunnel daemon (and DNS-over-HTTPS client)";
     homepage    = "https://www.cloudflare.com/products/tunnel";
     license     = licenses.asl20;
