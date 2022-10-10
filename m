From: =?utf-8?q?Elizabeth_Pa=C5=BA?= <me@ehllie.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/14] python3Packages.txtai: init at 5.0.0
Date: Mon, 10 Oct 2022 19:43:32 +0000
Message-ID: <195402.patch.cabf7d7edeed@nixpkgs.nixlore.dev>
In-Reply-To: <195402@nixpkgs.nixlore.dev>
References: <195402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195402/commits/cabf7d7edeed8e22fbb9a5021e16748920a9f42c
X-GitHub-Login: ehllie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/txtai/default.nix          | 105 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 107 insertions(+)
 create mode 100644 pkgs/development/python-modules/txtai/default.nix

diff --git a/pkgs/development/python-modules/txtai/default.nix b/pkgs/development/python-modules/txtai/default.nix
new file mode 100644
index 000000000000..78ed42a61281
--- /dev/null
+++ b/pkgs/development/python-modules/txtai/default.nix
@@ -0,0 +1,105 @@
+{ lib
+, buildPythonPackage
+, fetchzip
+, fetchFromGitHub
+, black
+, coverage
+, pre-commit
+, pylint
+, faiss
+, numpy
+, pyyaml
+, torch
+, transformers
+, unittestCheckHook
+, aiohttp
+, fastapi
+, uvicorn
+, libcloud
+, rich
+, networkx
+, python-louvain
+, beautifulsoup4
+, fasttext
+, imagehash
+, nltk
+, onnx
+, onnxmltools
+, onnxruntime
+, pandas
+, pillow
+, sentencepiece
+, soundfile
+, tika
+, timm
+}:
+let
+  extras = {
+    dev = [ black coverage pre-commit pylint ];
+    api = [ aiohttp fastapi uvicorn ];
+    cloud = [ libcloud ];
+    console = [ rich ];
+    graph = [ networkx python-louvain ];
+    model = [ onnxruntime ];
+    pipeline = [
+      beautifulsoup4
+      fasttext
+      imagehash
+      nltk
+      onnx
+      onnxmltools
+      onnxruntime
+      pandas
+      pillow
+      sentencepiece
+      soundfile
+      tika
+      timm
+    ];
+
+  };
+in
+buildPythonPackage rec {
+  pname = "txtai";
+  version = "5.0.0";
+  src = fetchFromGitHub {
+    owner = "neuml";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-h1SXh4eJGuVZ90mLERzJ1dWaXBaMfkZOwnm5vNb+2Tc=";
+  };
+
+
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace '"faiss-cpu>=1.7.1.post2"' '"faiss>=*"'
+  '';
+
+  propagatedBuildInputs = [ faiss numpy pyyaml torch transformers ];
+
+  checkInputs = [ unittestCheckHook ] ++ passthru.optional-dependencies.all;
+
+  testData = fetchzip {
+    url = "https://github.com/neuml/txtai/releases/download/v3.5.0/tests.tar.gz";
+    hash = "sha256-+JFCh+LFlhiIpjPKQrObW/nAPYNPqs7KXhG8bzdY7vw=";
+  };
+
+  preCheck = ''
+    substituteInPlace test/python/utils.py \
+      --replace '/tmp/txtai' '${testData}'
+    export TOKENIZERS_PARALLELISM=false
+  '';
+
+  unittestFlags = [ "-v" "-s" "./test/python" ];
+
+  passthru.optional-dependencies = with builtins;
+    extras // { all = concatLists (attrValues extras); };
+
+  meta = with lib; {
+    description = "Build AI-powered semantic search applications ";
+    homepage = "https://github.com/neuml/txtai";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ ehllie ];
+  };
+
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 30f13871f1e2..03b74498d411 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11396,6 +11396,8 @@ in {
 
   txrequests = callPackage ../development/python-modules/txrequests { };
 
+  txtai = callPackage ../development/python-modules/txtai { };
+
   txtorcon = callPackage ../development/python-modules/txtorcon { };
 
   txzmq = callPackage ../development/python-modules/txzmq { };
