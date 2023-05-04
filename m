From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/31] python310Packages.pkutils: remove semver constraint
Date: Thu, 04 May 2023 00:41:41 +0000
Message-ID: <229780.patch.2d8ce3358ed0@nixpkgs.nixlore.dev>
In-Reply-To: <229780@nixpkgs.nixlore.dev>
References: <229780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229780/commits/2d8ce3358ed04ffd141d4ddbe216f21a71e628f3
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pkutils/default.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pkutils/default.nix b/pkgs/development/python-modules/pkutils/default.nix
index 6ca68dbe6245..e626c9bd587c 100644
--- a/pkgs/development/python-modules/pkutils/default.nix
+++ b/pkgs/development/python-modules/pkutils/default.nix
@@ -3,6 +3,7 @@
 , fetchFromGitHub
 , nose
 , pythonOlder
+, pythonRelaxDepsHook
 , semver
 }:
 
@@ -16,10 +17,18 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "reubano";
     repo = "pkutils";
-    rev = "v${version}";
+    rev = "refs/tags/v${version}";
     hash = "sha256-AK+xX+LPz6IVLZedsqMUm7G28ue0s3pXgIzxS4EHHLE=";
   };
 
+  pythonRelaxDeps = [
+    "semver"
+  ];
+
+  nativeBuildInputs = [
+    pythonRelaxDepsHook
+  ];
+
   propagatedBuildInputs = [
     semver
   ];
