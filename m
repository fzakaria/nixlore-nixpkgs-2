From: "Ivan Mincik" <ivan.mincik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.geopandas: drop Python 3.8 support
Date: Tue, 19 Sep 2023 08:39:47 +0000
Message-ID: <256061.patch.7c76105a0a0f@nixpkgs.nixlore.dev>
In-Reply-To: <256061@nixpkgs.nixlore.dev>
References: <256061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256061/commits/7c76105a0a0f6fb66d8be5b27b47012dec02f380
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GeoPandas 0.14 drops support for Python 3.8.
See: https://github.com/geopandas/geopandas/releases/tag/v0.14.0
---
 pkgs/development/python-modules/geopandas/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/geopandas/default.nix b/pkgs/development/python-modules/geopandas/default.nix
index 809a9ff1072e..e176a614e8d6 100644
--- a/pkgs/development/python-modules/geopandas/default.nix
+++ b/pkgs/development/python-modules/geopandas/default.nix
@@ -17,7 +17,7 @@ buildPythonPackage rec {
   version = "0.14.0";
   format = "setuptools";
 
-  disabled = pythonOlder "3.8";
+  disabled = pythonOlder "3.9";
 
   src = fetchFromGitHub {
     owner = "geopandas";
