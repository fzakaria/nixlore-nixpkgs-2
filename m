From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python310Packages.pywick: fix build
Date: Sat, 01 Jul 2023 02:05:09 +0000
Message-ID: <240836.patch.bfda2c988f59@nixpkgs.nixlore.dev>
In-Reply-To: <240836@nixpkgs.nixlore.dev>
References: <240836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240836/commits/bfda2c988f593beff203ed3118bc7af4c2c41929
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pywick/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pywick/default.nix b/pkgs/development/python-modules/pywick/default.nix
index 5d685d2496e6..df7d300c484b 100644
--- a/pkgs/development/python-modules/pywick/default.nix
+++ b/pkgs/development/python-modules/pywick/default.nix
@@ -2,6 +2,7 @@
 , fetchFromGitHub
 , pythonOlder
 , pytestCheckHook
+, albumentations
 , dill
 , h5py
 , hickle
@@ -9,6 +10,7 @@
 , opencv4
 , pandas
 , pillow
+, prodict
 , pycm
 , pyyaml
 , scipy
@@ -41,6 +43,7 @@ buildPythonPackage rec {
   '';
 
   propagatedBuildInputs = [
+    albumentations
     dill
     h5py
     hickle
@@ -48,6 +51,7 @@ buildPythonPackage rec {
     opencv4
     pandas
     pillow
+    prodict
     pycm
     pyyaml
     scipy
@@ -68,6 +72,5 @@ buildPythonPackage rec {
     homepage = "https://github.com/achaiah/pywick";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ bcdarwin ];
-    broken = true;  # Nixpkgs missing `albumentations` and `prodict`
   };
 }
