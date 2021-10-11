From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.google-cloud-storage: disable tests that requires docker
Date: Mon, 11 Oct 2021 06:17:23 +0000
Message-ID: <141235.patch.f9d6320135ec@nixpkgs.nixlore.dev>
In-Reply-To: <141235@nixpkgs.nixlore.dev>
References: <141235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141235/commits/f9d6320135ec341e853eb2594bcbb06cf856b141
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/google-cloud-storage/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/google-cloud-storage/default.nix b/pkgs/development/python-modules/google-cloud-storage/default.nix
index 5737731b0728..80023aeb5e9b 100644
--- a/pkgs/development/python-modules/google-cloud-storage/default.nix
+++ b/pkgs/development/python-modules/google-cloud-storage/default.nix
@@ -54,6 +54,7 @@ buildPythonPackage rec {
     "tests/system/test_bucket.py"
     "tests/system/test_fileio.py"
     "tests/system/test_kms_integration.py"
+    "tests/conformance/test_conformance.py" # requires docker
   ];
 
   # prevent google directory from shadowing google imports
