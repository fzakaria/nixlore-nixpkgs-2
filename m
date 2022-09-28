From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] python310Packages.grpcio-status: 1.49.1 -> 1.50.0
Date: Wed, 28 Sep 2022 16:02:15 +0000
Message-ID: <193352.patch.0251abfdcbe7@nixpkgs.nixlore.dev>
In-Reply-To: <193352@nixpkgs.nixlore.dev>
References: <193352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193352/commits/0251abfdcbe7b1eda48b465f14c5937aa984672a
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/grpcio-status/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/grpcio-status/default.nix b/pkgs/development/python-modules/grpcio-status/default.nix
index db2ece3e21c3..0f659c0a14e2 100644
--- a/pkgs/development/python-modules/grpcio-status/default.nix
+++ b/pkgs/development/python-modules/grpcio-status/default.nix
@@ -9,19 +9,19 @@
 
 buildPythonPackage rec {
   pname = "grpcio-status";
-  version = "1.49.1";
+  version = "1.50.0";
   format = "setuptools";
 
   disabled = pythonOlder "3.6";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-ZY9I3BRu4Me27r0wLXTg1FwAcnwgA1/1HWh1DbrM9dk=";
+    sha256 = "69be81c4317ec77983fb0eab80221a01e86e833e0fcf2f6acea0a62597c84b93";
   };
 
   postPatch = ''
     substituteInPlace setup.py \
-    --replace 'protobuf>=4.21.3' 'protobuf'
+      --replace 'protobuf>=4.21.6' 'protobuf'
   '';
 
   propagatedBuildInputs = [
