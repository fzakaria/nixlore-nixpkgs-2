From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] starboard-octant-plugin: remove unused dependency and compile smaller
Date: Wed, 27 Jan 2021 15:56:53 +0000
Message-ID: <110945.patch.1a9e4e109bb2@nixpkgs.nixlore.dev>
In-Reply-To: <110945@nixpkgs.nixlore.dev>
References: <110945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110945/commits/1a9e4e109bb2c621fbdb929427cc05948dbf2733
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added -s and -w ldflags to minify starboard-octant-plugin
---
 .../cluster/octant/plugins/starboard-octant-plugin.nix          | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/networking/cluster/octant/plugins/starboard-octant-plugin.nix b/pkgs/applications/networking/cluster/octant/plugins/starboard-octant-plugin.nix
index 8e5942a033f9..d5ca68693dc0 100644
--- a/pkgs/applications/networking/cluster/octant/plugins/starboard-octant-plugin.nix
+++ b/pkgs/applications/networking/cluster/octant/plugins/starboard-octant-plugin.nix
@@ -13,6 +13,8 @@ buildGoModule rec {
 
   vendorSha256 = "sha256-fhIIqirEEdqn/n8bBtLw07fEGfnpC/8SOLbkhnytyME=";
 
+  buildFlagsArray = [ "-ldflags=" "-s" "-w" ];
+
   meta = with lib; {
     description = "Octant plugin for viewing Starboard security information";
     longDescription = ''
