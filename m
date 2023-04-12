From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3.pkgs.nc-dnsapi: 0.1.5 -> 0.1.6
Date: Wed, 12 Apr 2023 17:54:47 +0000
Message-ID: <225924.patch.860a557c3e36@nixpkgs.nixlore.dev>
In-Reply-To: <225924@nixpkgs.nixlore.dev>
References: <225924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225924/commits/860a557c3e36175e42d4371a12f51e078a486215
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/nc-dnsapi/default.nix            | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/nc-dnsapi/default.nix b/pkgs/development/python-modules/nc-dnsapi/default.nix
index 79838120f614..b68ef8fdf055 100644
--- a/pkgs/development/python-modules/nc-dnsapi/default.nix
+++ b/pkgs/development/python-modules/nc-dnsapi/default.nix
@@ -1,17 +1,18 @@
 { lib
 , buildPythonPackage
-, fetchPypi
+, fetchFromGitHub
 , requests
 }:
 
 buildPythonPackage rec {
   pname = "nc-dnsapi";
-  version = "0.1.5";
+  version = "0.1.6";
 
-  src = fetchPypi {
-    inherit version;
-    pname = "nc_dnsapi";
-    hash = "sha256-1fvzr3e0ZAbSDOovhLz5GHJCS6l+K89fbYHoaWxO9cA=";
+  src = fetchFromGitHub {
+    owner = "nbuchwitz";
+    repo = "nc_dnsapi";
+    rev = "v${version}";
+    hash = "sha256-OE4+wJbJbUZ+YB5J5OyvytLFCcrnXCeZEqmphHKKprQ=";
   };
 
   propagatedBuildInputs = [ requests ];
