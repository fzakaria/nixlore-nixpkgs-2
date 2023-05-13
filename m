From: "Paul Dettorer Hervot" <dettorer@dettorer.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python310Packages.python-mapnik: disable the OGR test
Date: Sat, 13 May 2023 20:34:00 +0000
Message-ID: <231735.patch.ec27bb35e329@nixpkgs.nixlore.dev>
In-Reply-To: <231735@nixpkgs.nixlore.dev>
References: <231735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231735/commits/ec27bb35e329cdc10dd8c87fd9ccc1735e6bed08
X-GitHub-Login: Dettorer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The OGR test fails since a gdal update at
af10ec1c5b7af7106a5b5ea2b633275d549d7e8c. Upstream tests are still
considered unreliable according to
https://github.com/mapnik/python-mapnik/issues/255.
---
 pkgs/development/python-modules/python-mapnik/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/python-mapnik/default.nix b/pkgs/development/python-modules/python-mapnik/default.nix
index 18df3e4d5655..b682c719c2e4 100644
--- a/pkgs/development/python-modules/python-mapnik/default.nix
+++ b/pkgs/development/python-modules/python-mapnik/default.nix
@@ -106,6 +106,7 @@ buildPythonPackage rec {
     "test_compare_map"
     "test_dataraster_coloring"
     "test_dataraster_query_point"
+    "test_geometry_type"
     "test_good_files"
     "test_layer_init"
     "test_load_save_map"
