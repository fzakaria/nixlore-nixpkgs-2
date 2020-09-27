From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tegola: exclude `example` package
Date: Sun, 27 Sep 2020 00:46:37 +0000
Message-ID: <98900.patch.a514f5f048b9@nixpkgs.nixlore.dev>
In-Reply-To: <98900@nixpkgs.nixlore.dev>
References: <98900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98900/commits/a514f5f048b948f76cffbd6b42b08fb14670510f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/tegola/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/servers/tegola/default.nix b/pkgs/servers/tegola/default.nix
index e7922c767118..ec049c6b0101 100644
--- a/pkgs/servers/tegola/default.nix
+++ b/pkgs/servers/tegola/default.nix
@@ -15,6 +15,8 @@ buildGoPackage rec {
 
   buildFlagsArray = [ "-ldflags=-s -w -X ${goPackagePath}/cmd/tegola/cmd.Version=${version}" ];
 
+  excludedPackages = [ "example" ];
+
   meta = with stdenv.lib; {
     homepage = "https://www.tegola.io/";
     description = "Mapbox Vector Tile server";
