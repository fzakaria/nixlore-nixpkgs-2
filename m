From: "Brad Fitzpatrick" <brad@danga.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] tailscale: remove old xversion tag
Date: Sun, 16 Jan 2022 22:31:42 +0000
Message-ID: <155271.patch.1f2d201572c5@nixpkgs.nixlore.dev>
In-Reply-To: <155271@nixpkgs.nixlore.dev>
References: <155271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155271/commits/1f2d201572c5754687cc75ec729d54681b0678a0
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tailscale stopped using that tag several releases ago.

(cherry picked from commit 6675c8e96d401881c60f3add3c5703319fc645f4)
---
 pkgs/servers/tailscale/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/servers/tailscale/default.nix b/pkgs/servers/tailscale/default.nix
index 77361f3c35e8..28eabf543d77 100644
--- a/pkgs/servers/tailscale/default.nix
+++ b/pkgs/servers/tailscale/default.nix
@@ -21,8 +21,6 @@ buildGoModule rec {
 
   subPackages = [ "cmd/tailscale" "cmd/tailscaled" ];
 
-  tags = [ "xversion" ];
-
   ldflags = [ "-X tailscale.com/version.Long=${version}" "-X tailscale.com/version.Short=${version}" ];
 
   postInstall = lib.optionalString stdenv.isLinux ''
