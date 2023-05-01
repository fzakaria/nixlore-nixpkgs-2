From: "Raghav Sood" <r@raghavsood.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ledgerblue: 0.1.44 -> 0.1.47
Date: Mon, 01 May 2023 07:27:56 +0000
Message-ID: <229241.patch.6c274535ba24@nixpkgs.nixlore.dev>
In-Reply-To: <229241@nixpkgs.nixlore.dev>
References: <229241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229241/commits/6c274535ba24551cc1d41b59ea151e2b0185f5bb
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ledgerblue/default.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ledgerblue/default.nix b/pkgs/development/python-modules/ledgerblue/default.nix
index be5b87146901..f442d1be0578 100644
--- a/pkgs/development/python-modules/ledgerblue/default.nix
+++ b/pkgs/development/python-modules/ledgerblue/default.nix
@@ -1,13 +1,16 @@
 { lib
 , buildPythonPackage
+, bleak
 , ecpy
 , fetchPypi
 , future
 , hidapi
+, nfcpy
 , pillow
 , protobuf
 , pycrypto
 , pycryptodomex
+, pyelftools
 , pythonOlder
 , python-u2flib-host
 , websocket-client
@@ -15,24 +18,27 @@
 
 buildPythonPackage rec {
   pname = "ledgerblue";
-  version = "0.1.44";
+  version = "0.1.47";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-pOLpeej10G7Br8juTuQOSuCbhMjAP4aY0/JwnmJRblk=";
+    hash = "sha256-xe8ude2JzrdmJqwzqLlxRO697IjcGuQgGG6c3nQ/drg=";
   };
 
   propagatedBuildInputs = [
+    bleak
     ecpy
     future
     hidapi
+    nfcpy
     pillow
     protobuf
     pycrypto
     pycryptodomex
+    pyelftools
     python-u2flib-host
     websocket-client
   ];
