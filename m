From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.httpcore: add some key reverse dependencies to passthru.tests
Date: Sun, 13 Nov 2022 18:03:26 +0000
Message-ID: <201056.patch.53cb1a05d601@nixpkgs.nixlore.dev>
In-Reply-To: <201056@nixpkgs.nixlore.dev>
References: <201056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201056/commits/53cb1a05d6018b5059ec2664aa4db8c251c39597
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/httpcore/default.nix       | 25 +++++++++++++------
 1 file changed, 18 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/httpcore/default.nix b/pkgs/development/python-modules/httpcore/default.nix
index db2c18c1ff7a..f6fbe3b70fbc 100644
--- a/pkgs/development/python-modules/httpcore/default.nix
+++ b/pkgs/development/python-modules/httpcore/default.nix
@@ -14,6 +14,12 @@
 , pythonOlder
 , sniffio
 , socksio
+
+# for passthru.tests
+, falcon
+, httpx
+, pytest-httpx
+, respx
 }:
 
 buildPythonPackage rec {
@@ -48,13 +54,18 @@ buildPythonPackage rec {
     sniffio
   ];
 
-  passthru.optional-dependencies = {
-    http2 = [
-      h2
-    ];
-    socks = [
-      socksio
-    ];
+  passthru = {
+    optional-dependencies = {
+      http2 = [
+        h2
+      ];
+      socks = [
+        socksio
+      ];
+    };
+    tests = {
+      inherit falcon httpx pytest-httpx respx;
+    };
   };
 
   checkInputs = [
