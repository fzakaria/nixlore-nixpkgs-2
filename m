From: =?utf-8?q?Elizabeth_Pa=C5=BA?= <me@ehllie.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/14] fixup! python3Packages.hnswlib: init at 0.6.2
Date: Mon, 10 Oct 2022 19:43:41 +0000
Message-ID: <195402.patch.ec73dc4cfe34@nixpkgs.nixlore.dev>
In-Reply-To: <195402@nixpkgs.nixlore.dev>
References: <195402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195402/commits/ec73dc4cfe3466e6d31ef6e101659596eee6acfc
X-GitHub-Login: ehllie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hnswlib/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/hnswlib/default.nix b/pkgs/development/python-modules/hnswlib/default.nix
index eb525b6e0665..0f1a46657969 100644
--- a/pkgs/development/python-modules/hnswlib/default.nix
+++ b/pkgs/development/python-modules/hnswlib/default.nix
@@ -1,6 +1,7 @@
 { buildPythonPackage
 , fetchFromGitHub
 , unittestCheckHook
+, pybind11
 , lib
 , numpy
 }: buildPythonPackage rec {
@@ -10,14 +11,16 @@
     owner = "nmslib";
     repo = pname;
     rev = "v${version}";
-    hash = "";
+    hash = "sha256-j6olj6I5rzLvUCaMU5UCjJlSzHOZipIISKM+NsJcQM0=";
   };
 
   propagatedBuildInputs = [ numpy ];
 
+  nativeBuildInputs = [ pybind11 ];
+
   checkInputs = [ unittestCheckHook ];
 
-  unittestFlags = [ "--start-directory" "python_bindings/tests" "--pattern" "*_test*.py" ];
+  unittestFlags = [ "-v" "-s" "python_bindings/tests" ];
 
   meta = with lib; {
     description = "Header-only C++/python library for fast approximate nearest neighbors";
