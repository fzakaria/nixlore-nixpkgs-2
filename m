From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] past-time: migrate to python3.pkgs.buildPythonApplication
Date: Wed, 07 Jun 2023 22:06:03 +0000
Message-ID: <236537.patch.5ead2d525b49@nixpkgs.nixlore.dev>
In-Reply-To: <236537@nixpkgs.nixlore.dev>
References: <236537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236537/commits/5ead2d525b49c4070598b514e5195fa1e8fcf513
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/past-time/default.nix | 14 +++++---------
 pkgs/top-level/all-packages.nix       |  2 +-
 2 files changed, 6 insertions(+), 10 deletions(-)

diff --git a/pkgs/tools/misc/past-time/default.nix b/pkgs/tools/misc/past-time/default.nix
index 3079b69ad348..4e551a041bdd 100644
--- a/pkgs/tools/misc/past-time/default.nix
+++ b/pkgs/tools/misc/past-time/default.nix
@@ -1,13 +1,9 @@
 { lib
-, buildPythonApplication
-, click
 , fetchFromGitHub
-, freezegun
-, pytestCheckHook
-, tqdm
+, python3
 }:
 
-buildPythonApplication rec {
+python3.pkgs.buildPythonApplication rec {
   pname = "past-time";
   version = "0.2.1";
   format = "setuptools";
@@ -16,15 +12,15 @@ buildPythonApplication rec {
     owner = "fabaff";
     repo = pname;
     rev = "refs/tags/${version}";
-    sha256 = "0yhc0630rmcx4ia9y6klpx002mavfmqf1s3jb2gz54jlccwqbfgl";
+    hash = "sha256-9LmFOWNUkvKfWHLo4HB1W1UBQL90Gp9UJJ3VDIYBDHo=";
   };
 
-  propagatedBuildInputs = [
+  propagatedBuildInputs = with python3.pkgs; [
     click
     tqdm
   ];
 
-  nativeCheckInputs = [
+  nativeCheckInputs = with python3.pkgs; [
     freezegun
     pytestCheckHook
   ];
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index be33c1d3d065..040b025741b9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11437,7 +11437,7 @@ with pkgs;
 
   cnping = callPackage ../tools/networking/cnping { };
 
-  past-time = python3Packages.callPackage ../tools/misc/past-time { };
+  past-time = callPackage ../tools/misc/past-time { };
 
   pastebinit = callPackage ../tools/misc/pastebinit { };
 
