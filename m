From: "Matej Urbas" <matej.urbas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] python3Packages.gradient-utils: added tests
Date: Sat, 23 Jan 2021 04:41:02 +0000
Message-ID: <110565.patch.07c21216df43@nixpkgs.nixlore.dev>
In-Reply-To: <110565@nixpkgs.nixlore.dev>
References: <110565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110565/commits/07c21216df43691bcfd4f966055650a1b74bfc74
X-GitHub-Login: urbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/gradient-utils/default.nix | 26 ++++++++++++++-----
 1 file changed, 19 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/gradient-utils/default.nix b/pkgs/development/python-modules/gradient-utils/default.nix
index d7c77dfc893e..cf0ffb6bb417 100644
--- a/pkgs/development/python-modules/gradient-utils/default.nix
+++ b/pkgs/development/python-modules/gradient-utils/default.nix
@@ -1,28 +1,40 @@
 { buildPythonPackage
-, fetchPypi
+, fetchFromGitHub
 , hyperopt
 , lib
+, mock
 , numpy
+, poetry
 , prometheus_client
+, pytestCheckHook
 }:
 
 buildPythonPackage rec {
   pname = "gradient-utils";
   version = "0.3.2";
+  format = "pyproject";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "0a99yygv30vibfawk6zd1jd6lva8fjnr99l1ahaf0nqjyw6jl4nw";
+  src = fetchFromGitHub {
+    owner = "Paperspace";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "083hnkv19mhvdc8nx28f1nph50c903gxh9g9q8531abv0w8m0744";
   };
 
   postPatch = ''
-    sed -i 's/hyperopt==0.1.2/hyperopt>=0.1.2/' setup.py
-    sed -i 's/numpy==1.18.5/numpy>=1.18.5/' setup.py
+    substituteInPlace pyproject.toml \
+      --replace 'numpy = "1.18.5"' 'numpy = "^1.18.5"' \
+      --replace 'hyperopt = "0.1.2"' 'hyperopt = ">=0.1.2"'
   '';
 
+  nativeBuildInputs = [ poetry ];
+  checkInputs = [ mock pytestCheckHook ];
   propagatedBuildInputs = [ hyperopt prometheus_client numpy ];
 
-  pythonImportsCheck = [ "gradient_utils" ];
+  preCheck = "export HOSTNAME=myhost-experimentId";
+  disabledTests = [
+    "test_add_metrics_pushes_metrics" # requires a working prometheus push gateway
+  ];
 
   meta = with lib; {
     description = "Gradient ML SDK";
