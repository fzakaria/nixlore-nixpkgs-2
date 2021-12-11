From: "Dmitry Bogatov" <git#v1@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 040/100] python3.pkgs.canonicaljson: fetch source from git, not PyPI
Date: Sat, 11 Dec 2021 14:05:29 +0000
Message-ID: <150251.patch.89f10704b6fb@nixpkgs.nixlore.dev>
In-Reply-To: <150251@nixpkgs.nixlore.dev>
References: <150251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150251/commits/89f10704b6fb0bc9889362f5c81bd07d154cb7bd
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uploads to PyPI often do not include tests or documentation.
---
 .../python-modules/canonicaljson/default.nix           | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/canonicaljson/default.nix b/pkgs/development/python-modules/canonicaljson/default.nix
index b5679978c2cc..5bdc048fabfa 100644
--- a/pkgs/development/python-modules/canonicaljson/default.nix
+++ b/pkgs/development/python-modules/canonicaljson/default.nix
@@ -1,6 +1,6 @@
 { lib
 , buildPythonPackage
-, fetchPypi
+, fetchFromGitHub
 , frozendict
 , pytestCheckHook
 , pythonOlder
@@ -13,9 +13,11 @@ buildPythonPackage rec {
 
   disabled = pythonOlder "3.6";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "sha256-Xr3c10xbBm7mjsylZGUzjpsTgEZ+CpBvR5dpfJ+zgeI=";
+  src = fetchFromGitHub {
+     owner = "matrix-org";
+     repo = "python-canonicaljson";
+     rev = "v1.5.0";
+     sha256 = "0p8nr5b7cqdm1yr3gw3fv0jhidn6vv41v71j1hk8nm1nsk4g7n5m";
   };
 
   propagatedBuildInputs = [
