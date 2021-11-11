From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.distributed: add patch for CVE-2021-42343
Date: Thu, 11 Nov 2021 14:47:43 +0000
Message-ID: <145499.patch.1b1ffffdea91@nixpkgs.nixlore.dev>
In-Reply-To: <145499@nixpkgs.nixlore.dev>
References: <145499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145499/commits/1b1ffffdea91d6e53d2a7d26349fc38382715e2d
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/distributed/default.nix            | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/development/python-modules/distributed/default.nix b/pkgs/development/python-modules/distributed/default.nix
index 8ce554e6f6be..280a2fddc5a1 100644
--- a/pkgs/development/python-modules/distributed/default.nix
+++ b/pkgs/development/python-modules/distributed/default.nix
@@ -1,6 +1,7 @@
 { lib
 , buildPythonPackage
 , fetchPypi
+, fetchpatch
 , click
 , cloudpickle
 , dask
@@ -29,6 +30,16 @@ buildPythonPackage rec {
     sha256 = "sha256-Qn/n4Ee7rXQTxl1X5W+k1rHPkh/SBqPSyquUv5FTw9s=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "CVE-2021-42343.patch";
+      url = "https://github.com/dask/distributed/commit/afce4be8e05fb180e50a9d9e38465f1a82295e1b.patch";
+      sha256 = "1rww36948lrffbg0r94lav0ki1v5vvqi7jfdflhlnb5dz0rnw686";
+      # conflicts and we don't run the tests at the moment anyway
+      excludes = [ "distributed/deploy/tests/*" ];
+    })
+  ];
+
   propagatedBuildInputs = [
       click cloudpickle dask msgpack psutil six
       sortedcontainers tblib toolz tornado zict pyyaml mpi4py bokeh
