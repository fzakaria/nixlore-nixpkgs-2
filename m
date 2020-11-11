From: "DavHau" <hsngrmpf+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildPythonPackage: add api version for automation tools
Date: Wed, 11 Nov 2020 05:44:56 +0000
Message-ID: <103401.patch.8027d45aa0a4@nixpkgs.nixlore.dev>
In-Reply-To: <103401@nixpkgs.nixlore.dev>
References: <103401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103401/commits/8027d45aa0a415202b3d83f9e61dfaff84b93674
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 044f30e76174..b59fca75ce16 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -137,6 +137,16 @@ in {
 
   recursivePthLoader = callPackage ../development/python-modules/recursive-pth-loader { };
 
+  # meta
+
+  _meta.apiVersion = {
+    # Increase version if buildPythonPackage is changed
+    # in a backwards incompatible manner.
+    buildPythonPackage = 1;
+  };
+
+  # packages
+
   setuptools = if isPy27 then
     callPackage ../development/python-modules/setuptools/44.0.nix { }
   else
