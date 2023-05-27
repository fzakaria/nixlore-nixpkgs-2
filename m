From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.requests: add some key reverse-dependencies to passthru.tests
Date: Sat, 27 May 2023 11:17:42 +0000
Message-ID: <234410.patch.b0d1fbca8f0e@nixpkgs.nixlore.dev>
In-Reply-To: <234410@nixpkgs.nixlore.dev>
References: <234410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234410/commits/b0d1fbca8f0ef96bf99dbf557cb1ce55aa8369be
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/requests/default.nix       | 32 +++++++++++++++++++
 1 file changed, 32 insertions(+)

diff --git a/pkgs/development/python-modules/requests/default.nix b/pkgs/development/python-modules/requests/default.nix
index 23506a63f1ae..864ddb2dc725 100644
--- a/pkgs/development/python-modules/requests/default.nix
+++ b/pkgs/development/python-modules/requests/default.nix
@@ -14,6 +14,21 @@
 , pytestCheckHook
 , pythonOlder
 , urllib3
+
+# for passthru.tests
+, cachecontrol
+, httmock
+, msrest
+, openapi-core
+, pysaml2
+, requests-file
+, requests-hawk
+, requests-mock
+, requests-oauthlib
+, requests-toolbelt
+, requestsexceptions
+, responses
+, treq
 }:
 
 buildPythonPackage rec {
@@ -84,6 +99,23 @@ buildPythonPackage rec {
     "requests"
   ];
 
+  passthru.tests = {
+    inherit
+      cachecontrol
+      httmock
+      msrest
+      openapi-core
+      pysaml2
+      requests-file
+      requests-hawk
+      requests-mock
+      requests-oauthlib
+      requests-toolbelt
+      requestsexceptions
+      responses
+      treq;
+  };
+
   meta = with lib; {
     description = "HTTP library for Python";
     homepage = "http://docs.python-requests.org/";
