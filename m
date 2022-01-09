From: "Brad Fitzpatrick" <brad@danga.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tailscale: remove old xversion tag
Date: Sun, 09 Jan 2022 03:55:48 +0000
Message-ID: <154100.patch.19e83a9cacee@nixpkgs.nixlore.dev>
In-Reply-To: <154100@nixpkgs.nixlore.dev>
References: <154100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154100/commits/19e83a9cacee31335358c86d4dca8c3eeb4a32d6
X-GitHub-Login: bradfitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tailscale stopped using that tag several releases ago.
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
