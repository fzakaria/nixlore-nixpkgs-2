From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.httpcore: 0.15.0 -> 0.16.0
Date: Sun, 13 Nov 2022 18:03:25 +0000
Message-ID: <201056.patch.e3d7ce5d48e2@nixpkgs.nixlore.dev>
In-Reply-To: <201056@nixpkgs.nixlore.dev>
References: <201056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201056/commits/e3d7ce5d48e2c05cdf01b2861e94d9a197a11266
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/httpcore/default.nix       | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/httpcore/default.nix b/pkgs/development/python-modules/httpcore/default.nix
index 5016ece96f2f..db2c18c1ff7a 100644
--- a/pkgs/development/python-modules/httpcore/default.nix
+++ b/pkgs/development/python-modules/httpcore/default.nix
@@ -3,6 +3,7 @@
 , buildPythonPackage
 , certifi
 , fetchFromGitHub
+, fetchpatch
 , h11
 , h2
 , pproxy
@@ -17,7 +18,7 @@
 
 buildPythonPackage rec {
   pname = "httpcore";
-  version = "0.15.0";
+  version = "0.16.0";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -26,13 +27,19 @@ buildPythonPackage rec {
     owner = "encode";
     repo = pname;
     rev = version;
-    hash = "sha256-FF3Yzac9nkVcA5bHVOz2ymvOelSfJ0K6oU8UWpBDcmo=";
+    hash = "sha256-mnd2VRtuDU0hCpzrMOWXHEj3NkF0GL8jRLhbrT+jXzg=";
   };
 
-  postPatch = ''
-    substituteInPlace setup.py \
-      --replace "h11>=0.11,<0.13" "h11>=0.11,<0.14"
-  '';
+  patches = [
+    # upstream have moved to pytest-httpbin 2.x. we have not.
+    (fetchpatch {
+      name = "restore-httpbin-error-suppression.patch";
+      url = "https://github.com/encode/httpcore/commit/168c8a71b299ba1e4b5a4a556dbcf3c30d953f53.patch";
+      includes = [ "setup.cfg" ];
+      revert = true;
+      hash = "sha256-Re33tZAgKl+KSTFhbZoRz1jJVgb/6OxLjral8dBaOJE=";
+    })
+  ];
 
   propagatedBuildInputs = [
     anyio
