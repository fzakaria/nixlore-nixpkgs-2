From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python310Packages.home-assistant-chip-core: 2023.4.1 -> 2023.5.2
Date: Tue, 16 May 2023 23:34:25 +0000
Message-ID: <232316.patch.ff32d323fb7c@nixpkgs.nixlore.dev>
In-Reply-To: <232316@nixpkgs.nixlore.dev>
References: <232316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232316/commits/ff32d323fb7caf77da001186c6dbd17b7c1b3638
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/home-assistant-libs/chip-wheels/releases/tag/2023.5.0
https://github.com/home-assistant-libs/chip-wheels/releases/tag/2023.5.1
https://github.com/home-assistant-libs/chip-wheels/releases/tag/2023.5.2
---
 .../home-assistant-chip-core/default.nix             | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/home-assistant-chip-core/default.nix b/pkgs/development/python-modules/home-assistant-chip-core/default.nix
index 470d4c6f3952..35caf1e9d8d4 100644
--- a/pkgs/development/python-modules/home-assistant-chip-core/default.nix
+++ b/pkgs/development/python-modules/home-assistant-chip-core/default.nix
@@ -11,9 +11,12 @@
 , openssl_1_1
 
 # propagates
+, aenum
 , coloredlogs
 , construct
+, cryptography
 , dacite
+, ecdsa
 , rich
 , pyyaml
 , ipdb
@@ -24,7 +27,7 @@
 
 buildPythonPackage rec {
   pname = "home-assistant-chip-core";
-  version = "2023.4.1";
+  version = "2023.5.2";
   format = "wheel";
 
   disabled = pythonOlder "3.7";
@@ -33,11 +36,11 @@ buildPythonPackage rec {
     system = {
       "aarch64-linux" = {
         name = "aarch64";
-        hash = "sha256-Rke4cVHdpJjrqqiNKWFwglerr61VyiTNKj8AhLE0+Xo=";
+        hash = "sha256-25TzM5UMkeGJe4NLUWQXeZ8TQvfdd9NAdsRIw870/0s=";
       };
       "x86_64-linux" = {
         name = "x86_64";
-        hash = "sha256-ihbbNFuR+3SLzdZgApJawpwnZeo1HPoOBWJXkY+5RSM=";
+        hash = "sha256-KfQ/Ta+BqOHCrB+6ipaPWKkM7fH/ChtkrvtZdVrNpnI=";
       };
     }.${stdenv.system} or (throw "Unsupported system");
   in fetchPypi {
@@ -59,9 +62,12 @@ buildPythonPackage rec {
   ];
 
   propagatedBuildInputs = [
+    aenum
     coloredlogs
     construct
+    cryptography
     dacite
+    ecdsa
     rich
     pyyaml
     ipdb
