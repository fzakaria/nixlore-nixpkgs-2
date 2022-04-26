From: "papojari" <papojari-git.ovoid@aleeas.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pixel2svg: init at 0.3.0
Date: Tue, 26 Apr 2022 20:24:45 +0000
Message-ID: <170487.patch.beb20806b4fe@nixpkgs.nixlore.dev>
In-Reply-To: <170487@nixpkgs.nixlore.dev>
References: <170487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170487/commits/beb20806b4fe6e8ce926fcfee80833518f765bb2
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/pixel2svg/default.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/tools/graphics/pixel2svg/default.nix b/pkgs/tools/graphics/pixel2svg/default.nix
index 1ca8ee6e04f2..bfb00804b870 100644
--- a/pkgs/tools/graphics/pixel2svg/default.nix
+++ b/pkgs/tools/graphics/pixel2svg/default.nix
@@ -1,14 +1,12 @@
-{ lib, buildPythonPackage, fetchFromGitHub, python310Packages }:
+{ lib, buildPythonPackage, fetchurl, python310Packages }:
 
 python310Packages.buildPythonPackage rec {
   pname = "pixel2svg";
-  version = "0.5.0";
+  version = "0.3.0";
 
-  src = fetchFromGitHub {
-    owner = "cyChop";
-    repo = "pixel2svg-fork";
-    rev = "7eb24d3978675c9998c0a8cd3c7cba3e363b98a2";
-    sha256 = "sha256-ZuQ0cgjaunzAjVS23PapBLgCpflU7Qnd7dTVJX9v0fg=";
+  src = fetchurl {
+    url = "https://static.florian-berger.de/pixel2svg-${version}.zip";
+    sha256 = "sha256-aqcTTmZKcdRdVd8GGz5cuaQ4gjPapVJNtiiZu22TZgQ=";
   };
 
   propagatedBuildInputs = with python310Packages; [ pillow svgwrite ];
