From: =?utf-8?q?Elizabeth_Pa=C5=BA?= <me@ehllie.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/14] fixup! python3Packages.txtai: init at 5.0.0
Date: Mon, 10 Oct 2022 19:43:36 +0000
Message-ID: <195402.patch.04d9a99fe516@nixpkgs.nixlore.dev>
In-Reply-To: <195402@nixpkgs.nixlore.dev>
References: <195402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195402/commits/04d9a99fe516a2a363d77ffd94e5942cd0178959
X-GitHub-Login: ehllie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/txtai/default.nix | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/txtai/default.nix b/pkgs/development/python-modules/txtai/default.nix
index 78ed42a61281..2c65e25cec59 100644
--- a/pkgs/development/python-modules/txtai/default.nix
+++ b/pkgs/development/python-modules/txtai/default.nix
@@ -11,7 +11,7 @@
 , pyyaml
 , torch
 , transformers
-, unittestCheckHook
+, unittest2
 , aiohttp
 , fastapi
 , uvicorn
@@ -77,20 +77,26 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [ faiss numpy pyyaml torch transformers ];
 
-  checkInputs = [ unittestCheckHook ] ++ passthru.optional-dependencies.all;
+  checkInputs = [ unittest2 ] ++ passthru.optional-dependencies.all;
 
   testData = fetchzip {
     url = "https://github.com/neuml/txtai/releases/download/v3.5.0/tests.tar.gz";
     hash = "sha256-+JFCh+LFlhiIpjPKQrObW/nAPYNPqs7KXhG8bzdY7vw=";
   };
 
-  preCheck = ''
+  checkPhase = ''
+    runHook preCheck
+
     substituteInPlace test/python/utils.py \
       --replace '/tmp/txtai' '${testData}'
     export TOKENIZERS_PARALLELISM=false
+
+    python -m unittest discover -v -s test/python
+
+     runHook postCheck
   '';
 
-  unittestFlags = [ "-v" "-s" "./test/python" ];
+  # unittestFlags = [ "-v" "-sfsdafasd" "test/python" ];
 
   passthru.optional-dependencies = with builtins;
     extras // { all = concatLists (attrValues extras); };
