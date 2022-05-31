From: =?utf-8?q?Paul_T=C3=B6tterman?= <paul.totterman@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cloudflared: isn't broken after all
Date: Tue, 31 May 2022 22:27:37 +0000
Message-ID: <175652.patch.4f7a0e1d409f@nixpkgs.nixlore.dev>
In-Reply-To: <175652@nixpkgs.nixlore.dev>
References: <175652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175652/commits/4f7a0e1d409f12b2b5984ba26e0f1d6f7f9c1182
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Flaky tests resulted in broken status. Rebuilt fine.

(cherry picked from commit 05135c973d03f1bbc645ced9da2804a7d99afe76)
---
 pkgs/applications/networking/cloudflared/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/networking/cloudflared/default.nix b/pkgs/applications/networking/cloudflared/default.nix
index 72177650ffc3..96cddf0f42a0 100644
--- a/pkgs/applications/networking/cloudflared/default.nix
+++ b/pkgs/applications/networking/cloudflared/default.nix
@@ -29,7 +29,6 @@ buildGoModule rec {
   doCheck = !stdenv.isDarwin;
 
   meta = with lib; {
-    broken = (stdenv.isLinux && stdenv.isAarch64);
     description = "CloudFlare Tunnel daemon (and DNS-over-HTTPS client)";
     homepage    = "https://www.cloudflare.com/products/tunnel";
     license     = licenses.asl20;
