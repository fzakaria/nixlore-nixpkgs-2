From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.labelbox: 2.5.1 -> 2.5.4
Date: Tue, 04 May 2021 10:48:38 +0000
Message-ID: <121677.patch.a9558a193b2e@nixpkgs.nixlore.dev>
In-Reply-To: <121677@nixpkgs.nixlore.dev>
References: <121677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121677/commits/a9558a193b2ee5b5040a4ba3fcdb4c383047e569
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/labelbox/default.nix            | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/labelbox/default.nix b/pkgs/development/python-modules/labelbox/default.nix
index ce7cff4d79b8..e1ff7a98a022 100644
--- a/pkgs/development/python-modules/labelbox/default.nix
+++ b/pkgs/development/python-modules/labelbox/default.nix
@@ -4,28 +4,36 @@
 , requests
 , jinja2
 , pillow
+, dataclasses
+, pythonOlder
 , rasterio
 , shapely
 , ndjson
 , backoff
+, pydantic
 , google-api-core
 , backports-datetime-fromisoformat
 }:
 
 buildPythonPackage rec {
   pname = "labelbox";
-  version = "2.5.1";
+  version = "2.5.4";
+  disabled = pythonOlder "3.6";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "7f2cbc5d4869d8acde865ad519fc1cc85338247cd7cf534334f988a040679219";
+    sha256 = "sha256-L1KjP8Yzx9adTK84+Nf9JnirT4p3D3lwulWw6W1L/88=";
   };
 
   propagatedBuildInputs = [
     jinja2 requests pillow rasterio shapely ndjson backoff
-    google-api-core backports-datetime-fromisoformat
+    google-api-core backports-datetime-fromisoformat pydantic
   ];
 
+  postPatch = ''
+    substituteInPlace setup.py --replace "pydantic==1.8" "pydantic>=1.8"
+  '';
+
   # Test cases are not running on pypi or GitHub
   doCheck = false;
   pythonImportsCheck = [ "labelbox" ];
