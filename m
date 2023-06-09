From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python310Packages.pymedio: remove postPatch section
Date: Fri, 09 Jun 2023 03:50:17 +0000
Message-ID: <236779.patch.0a91f2813859@nixpkgs.nixlore.dev>
In-Reply-To: <236779@nixpkgs.nixlore.dev>
References: <236779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236779/commits/0a91f28138591327d3e5d1a2d45af6a2dbb2d556
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pymedio/default.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/pymedio/default.nix b/pkgs/development/python-modules/pymedio/default.nix
index bae93d071d68..36673b071e61 100644
--- a/pkgs/development/python-modules/pymedio/default.nix
+++ b/pkgs/development/python-modules/pymedio/default.nix
@@ -13,6 +13,8 @@
 buildPythonPackage rec {
   pname = "pymedio";
   version = "0.2.14";
+  format = "setuptools";
+
   disabled = pythonOlder "3.9";
 
   src = fetchFromGitHub {
@@ -22,11 +24,6 @@ buildPythonPackage rec {
     hash = "sha256-x3CHoWASDrUoCXfj73NF+0Y/3Mb31dK2Lh+o4OD9ryk=";
   };
 
-  # relax Python dep to work with 3.10.x and 3.11.x
-  postPatch = ''
-    substituteInPlace setup.cfg --replace "!=3.10.*," "" --replace "!=3.11.*" ""
-  '';
-
   propagatedBuildInputs = [
     numpy
   ];
