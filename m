From: "Enno Richter" <enno@nerdworks.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.celery: include missing datafiles
Date: Tue, 18 Jul 2023 12:27:40 +0000
Message-ID: <244156.patch.6c0c07599d6e@nixpkgs.nixlore.dev>
In-Reply-To: <244156@nixpkgs.nixlore.dev>
References: <244156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244156/commits/6c0c07599d6e73b39b06d0efa7475783913b8682
X-GitHub-Login: elohmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/celery/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/python-modules/celery/default.nix b/pkgs/development/python-modules/celery/default.nix
index 836c270a4c03..eadb6f82015b 100644
--- a/pkgs/development/python-modules/celery/default.nix
+++ b/pkgs/development/python-modules/celery/default.nix
@@ -11,6 +11,7 @@
 , click-repl
 , dnspython
 , fetchPypi
+, fetchpatch
 , kombu
 , moto
 , pymongo
@@ -38,6 +39,15 @@ buildPythonPackage rec {
     hash = "sha256-Hqul7hTYyMC+2PYGPl4Q2r288jUDqGHPDhC3Ih2Zyw0=";
   };
 
+  patches = [
+    # Include required datafiles
+    # See https://github.com/celery/celery/pull/8379
+    (fetchpatch {
+      url = "https://github.com/celery/celery/commit/f8add5c7813f1e11cb56d21294aea491071c9bf4.patch";
+      hash = "sha256-YYAT1XMZ2Dm/pSjEBnoDOJ3XmkcgWAanjJIAj9cqzw8=";
+    })
+  ];
+
   propagatedBuildInputs = [
     billiard
     click
