From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mapcache: fix build on darwin
Date: Mon, 06 Feb 2023 22:19:31 +0000
Message-ID: <215012.patch.87208cc7daf6@nixpkgs.nixlore.dev>
In-Reply-To: <215012@nixpkgs.nixlore.dev>
References: <215012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215012/commits/87208cc7daf6542a9be4701a97db7a42d02ec951
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/geospatial/mapcache/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/servers/geospatial/mapcache/default.nix b/pkgs/servers/geospatial/mapcache/default.nix
index eea321abb22f..781edfce98c8 100644
--- a/pkgs/servers/geospatial/mapcache/default.nix
+++ b/pkgs/servers/geospatial/mapcache/default.nix
@@ -48,6 +48,8 @@ stdenv.mkDerivation rec {
     "-DAPACHE_MODULE_DIR=${placeholder "out"}/modules"
   ];
 
+  NIX_CFLAGS_COMPILE = "-std=c99";
+
   meta = with lib; {
     description = "A server that implements tile caching to speed up access to WMS layers";
     homepage = "https://mapserver.org/mapcache/";
