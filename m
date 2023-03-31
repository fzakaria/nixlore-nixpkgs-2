From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cartopy: fix failing tests with proj 9.2
Date: Fri, 31 Mar 2023 21:40:25 +0000
Message-ID: <224135.patch.0bafd61d9d0e@nixpkgs.nixlore.dev>
In-Reply-To: <224135@nixpkgs.nixlore.dev>
References: <224135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224135/commits/0bafd61d9d0e30ede4bfc3b02e9090fd4ace54b6
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/cartopy/default.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/development/python-modules/cartopy/default.nix b/pkgs/development/python-modules/cartopy/default.nix
index 68e2eaaf2f23..4bb8eeb2c492 100644
--- a/pkgs/development/python-modules/cartopy/default.nix
+++ b/pkgs/development/python-modules/cartopy/default.nix
@@ -2,6 +2,7 @@
 , buildPythonPackage
 , pythonOlder
 , fetchPypi
+, fetchpatch
 , cython
 , setuptools-scm
 , geos
@@ -34,6 +35,19 @@ buildPythonPackage rec {
     hash = "sha256-idVklxLIWCIxxuEYJaBMhfbwzulNu4nk2yPqvKHMJQo=";
   };
 
+  patches = [
+    # https://github.com/SciTools/cartopy/pull/2163
+    (fetchpatch {
+      url = "https://github.com/SciTools/cartopy/commit/7fb57e294914dbda0ebe8caaeac4deffe5e71639.patch";
+      hash = "sha256-qc14q+v2IMC+1NQ+OqLjUfJA3Sr5txniqS7CTQ6c7LI=";
+    })
+    # https://github.com/SciTools/cartopy/pull/2130
+    (fetchpatch {
+      url = "https://github.com/SciTools/cartopy/commit/6b4572ba1a8a877f28e25dfe9559c14b7a565958.patch";
+      hash = "sha256-0u6VJMrvoD9bRLHiQV4HQCKDyWEb9dDS2A3rjm6uqYw=";
+    })
+  ];
+
   nativeBuildInputs = [
     cython
     geos # for geos-config
