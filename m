From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] octoprint: update celery override
Date: Thu, 13 Jan 2022 14:01:50 +0000
Message-ID: <154889.patch.3bbec485b194@nixpkgs.nixlore.dev>
In-Reply-To: <154889@nixpkgs.nixlore.dev>
References: <154889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154889/commits/3bbec485b194e37b96e6f9e2244d8930d873f2b1
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/octoprint/default.nix       | 6 ++++--
 pkgs/development/python-modules/celery/default.nix | 2 ++
 2 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/octoprint/default.nix b/pkgs/applications/misc/octoprint/default.nix
index 716b750948b5..a38421b31789 100644
--- a/pkgs/applications/misc/octoprint/default.nix
+++ b/pkgs/applications/misc/octoprint/default.nix
@@ -129,9 +129,11 @@ let
               version = "5.0.0";
               src = oldAttrs.src.override {
                 inherit version;
-                sha256 = "sha256-MTkw/d3nA9jjcCmjBL+RQpzRGu72PFfebayp2Vjh8lU=";
+                hash = "sha256-MTkw/d3nA9jjcCmjBL+RQpzRGu72PFfebayp2Vjh8lU=";
               };
-              doCheck = false;
+              disabledTestPaths = [
+                "t/unit/backends/test_mongodb.py"
+              ];
             });
           }
         )
diff --git a/pkgs/development/python-modules/celery/default.nix b/pkgs/development/python-modules/celery/default.nix
index 877c740d9976..eabb3521416e 100644
--- a/pkgs/development/python-modules/celery/default.nix
+++ b/pkgs/development/python-modules/celery/default.nix
@@ -2,6 +2,7 @@
 , billiard
 , boto3
 , buildPythonPackage
+, case
 , click
 , click-didyoumean
 , click-plugins
@@ -45,6 +46,7 @@ buildPythonPackage rec {
 
   checkInputs = [
     boto3
+    case
     dnspython
     moto
     pymongo
