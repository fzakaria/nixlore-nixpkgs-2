From: "Ryan Hendrickson" <ryan.hendrickson@alum.mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.vmprof: fix build
Date: Sat, 20 May 2023 18:52:47 +0000
Message-ID: <233066.patch.fb55842f43dd@nixpkgs.nixlore.dev>
In-Reply-To: <233066@nixpkgs.nixlore.dev>
References: <233066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233066/commits/fb55842f43dd14e5c0a0b91d42d5f766a43c8285
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/vmprof/default.nix           | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/pkgs/development/python-modules/vmprof/default.nix b/pkgs/development/python-modules/vmprof/default.nix
index a9cc19f79c2e..17af0485c4ee 100644
--- a/pkgs/development/python-modules/vmprof/default.nix
+++ b/pkgs/development/python-modules/vmprof/default.nix
@@ -1,6 +1,7 @@
 { stdenv
 , lib
 , buildPythonPackage
+, fetchpatch
 , fetchPypi
 , colorama
 , libunwind
@@ -21,6 +22,22 @@ buildPythonPackage rec {
   buildInputs = [ libunwind ];
   propagatedBuildInputs = [ colorama requests six pytz ];
 
+  patches = [
+    (fetchpatch {
+      name = "${pname}-python-3.10-compat.patch";
+      # https://github.com/vmprof/vmprof-python/pull/198
+      url = "https://github.com/vmprof/vmprof-python/commit/e4e99e5aa677f96d1970d88c8a439f995f429f85.patch";
+      hash = "sha256-W/c6WtVuKi7xO2sCOr71mrZTWqI86bWg5a0FeDNolh0=";
+    })
+    (fetchpatch {
+      name = "${pname}-python-3.11-compat.patch";
+      # https://github.com/vmprof/vmprof-python/pull/251 (not yet merged)
+      url = "https://github.com/matthiasdiener/vmprof-python/compare/a1a1b5264ec0b197444c0053e44f8ae4ffed9353...13c39166363b960017393b614270befe01230be8.patch";
+      excludes = [ "test_requirements.txt" ];
+      hash = "sha256-3+0PVdAf83McNd93Q9dD4HLXt39UinVU5BA8jWfT6F4=";
+    })
+  ];
+
   # No tests included
   doCheck = false;
   pythonImportsCheck = [ "vmprof" ];
