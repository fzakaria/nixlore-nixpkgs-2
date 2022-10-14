From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.iaqualink: 0.4.1 -> 0.5.0
Date: Fri, 14 Oct 2022 06:58:42 +0000
Message-ID: <195921.patch.efc618093bfb@nixpkgs.nixlore.dev>
In-Reply-To: <195921@nixpkgs.nixlore.dev>
References: <195921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195921/commits/efc618093bfb74565c091c6c6e6462b807faae17
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/iaqualink/default.nix      | 37 +++++++++++++++----
 1 file changed, 29 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/iaqualink/default.nix b/pkgs/development/python-modules/iaqualink/default.nix
index 5806104d419f..3838c494cc8c 100644
--- a/pkgs/development/python-modules/iaqualink/default.nix
+++ b/pkgs/development/python-modules/iaqualink/default.nix
@@ -1,31 +1,52 @@
 { lib
-, aiohttp
 , buildPythonPackage
 , fetchFromGitHub
-, pytest-runner
+, hatch-vcs
+, hatchling
+, httpx
 , pytestCheckHook
 , pythonOlder
+, respx
 }:
 
 buildPythonPackage rec {
   pname = "iaqualink";
-  version = "0.4.1";
+  version = "0.5.0";
+  format = "pyproject";
+
   disabled = pythonOlder "3.8";
 
   src = fetchFromGitHub {
     owner = "flz";
     repo = "iaqualink-py";
     rev = "v${version}";
-    sha256 = "0xgxajw38jrc55xh8w8mq0dk82ml77mfs8yn05gcpv8l24y70chq";
+    hash = "sha256-ewPP2Xq+ecZGc5kokvLEsRokGqTWlymrzkwk480tapk=";
   };
 
-  nativeBuildInputs = [ pytest-runner ];
+  SETUPTOOLS_SCM_PRETEND_VERSION = version;
+
+  nativeBuildInputs = [
+    hatch-vcs
+    hatchling
+  ];
+
+  propagatedBuildInputs = [
+    httpx
+  ] ++ httpx.optional-dependencies.http2;
 
-  propagatedBuildInputs = [ aiohttp ];
+  checkInputs = [
+    pytestCheckHook
+    respx
+  ];
 
-  checkInputs = [ pytestCheckHook ];
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace "pytest --cov-config=pyproject.toml --cov-report=xml --cov-report=term --cov=src --cov=tests" ""
+  '';
 
-  pythonImportsCheck = [ "iaqualink" ];
+  pythonImportsCheck = [
+    "iaqualink"
+  ];
 
   meta = with lib; {
     description = "Python library for Jandy iAqualink";
