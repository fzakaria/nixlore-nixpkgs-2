From: "Jean-Philippe Bernardy" <jeanphilippe.bernardy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] tensorflow-tensorboard: 2.1.0 -> 2.2.0
Date: Wed, 23 Sep 2020 04:29:44 +0000
Message-ID: <98522.patch.3817350d51cc@nixpkgs.nixlore.dev>
In-Reply-To: <98522@nixpkgs.nixlore.dev>
References: <98522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98522/commits/3817350d51ccb213990332d6ba7807bdfb681920
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tensorflow-tensorboard/2/default.nix         | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/tensorflow-tensorboard/2/default.nix b/pkgs/development/python-modules/tensorflow-tensorboard/2/default.nix
index 945896dda018..5376b81c86ba 100644
--- a/pkgs/development/python-modules/tensorflow-tensorboard/2/default.nix
+++ b/pkgs/development/python-modules/tensorflow-tensorboard/2/default.nix
@@ -8,6 +8,7 @@
 , futures
 , absl-py
 , google-auth-oauthlib
+, tensorboard-plugin-wit
 }:
 
 # tensorflow/tensorboard is built from a downloaded wheel, because
@@ -16,20 +17,18 @@
 
 buildPythonPackage rec {
   pname = "tensorflow-tensorboard";
-  version = "2.1.0";
+  version = "2.2.0";
   format = "wheel";
 
-  src = fetchPypi ({
+  disabled = ! isPy3k; # Python 2 not supported any more in version 2.2
+
+  src = fetchPypi {
     pname = "tensorboard";
     inherit version;
     format = "wheel";
-  } // (if isPy3k then {
     python = "py3";
-    sha256 = "1wpjdzhjpcdkyaahzd4bl71k4l30z5c55280ndiwj32hw70lxrp6";
-  } else {
-    python = "py2";
-    sha256 = "1f805839xa36wxb7xac9fyxzaww92vw4d50vs6g61wnlr4byp00w";
-  }));
+    sha256 = "1vdsgmr9i0nshcg884bfhr4rz5vnf90y8jdxdjx1319dmmsvqsxv";
+  };
 
   propagatedBuildInputs = [
     numpy
@@ -39,6 +38,7 @@ buildPythonPackage rec {
     grpcio
     absl-py
     google-auth-oauthlib
+    tensorboard-plugin-wit
     # not declared in install_requires, but used at runtime
     # https://github.com/NixOS/nixpkgs/issues/73840
     wheel
