From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] steck: 0.6.0 -> 0.7.0
Date: Mon, 11 Jan 2021 05:40:48 +0000
Message-ID: <108998.patch.00ea65155e64@nixpkgs.nixlore.dev>
In-Reply-To: <108998@nixpkgs.nixlore.dev>
References: <108998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108998/commits/00ea65155e64bfe89d875d05c6a348c5b46b5dac
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/pinnwand/steck.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/pinnwand/steck.nix b/pkgs/servers/pinnwand/steck.nix
index 90f7d6b49f56..8d44f8160d03 100644
--- a/pkgs/servers/pinnwand/steck.nix
+++ b/pkgs/servers/pinnwand/steck.nix
@@ -2,11 +2,11 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "steck";
-  version = "0.6.0";
+  version = "0.7.0";
 
   src = python3Packages.fetchPypi {
     inherit pname version;
-    sha256 = "07gc5iwbyprb8nihnjjl2zd06z8p4nl3a3drzh9a8ny35ig1khq0";
+    sha256 = "1a3l427ibwck9zzzy1sp10hmjgminya08i4r9j4559qzy7lxghs1";
   };
 
   propagatedBuildInputs = with python3Packages; [
@@ -19,6 +19,9 @@ python3Packages.buildPythonApplication rec {
     toml
   ];
 
+  # tests are not in pypi package
+  doCheck = false;
+
   passthru.tests = nixosTests.pinnwand;
 
   meta = with lib; {
