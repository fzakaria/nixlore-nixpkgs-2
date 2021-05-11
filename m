From: "DavHau" <hsngrmpf+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] auditwheel: stop using python3Packages.callPackage
Date: Tue, 11 May 2021 17:07:17 +0000
Message-ID: <122607.patch.f33b7e4cc7ba@nixpkgs.nixlore.dev>
In-Reply-To: <122607@nixpkgs.nixlore.dev>
References: <122607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122607/commits/f33b7e4cc7ba0ba145fcc11fc22e708d009a3c4a
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../package-management/auditwheel/default.nix | 20 +++++++------------
 pkgs/top-level/all-packages.nix               |  2 +-
 2 files changed, 8 insertions(+), 14 deletions(-)

diff --git a/pkgs/tools/package-management/auditwheel/default.nix b/pkgs/tools/package-management/auditwheel/default.nix
index 0a7333fc7e3e..ff7668264dbb 100644
--- a/pkgs/tools/package-management/auditwheel/default.nix
+++ b/pkgs/tools/package-management/auditwheel/default.nix
@@ -1,37 +1,31 @@
 { lib
-, buildPythonApplication
-, fetchPypi
 , patchelf
-, pbr
-, pretend
-, pyelftools
-, pytestCheckHook
-, pythonOlder
+, python3
 }:
 
-buildPythonApplication rec {
+python3.pkgs.buildPythonApplication rec {
   pname = "auditwheel";
   version = "4.0.0";
 
-  disabled = pythonOlder "3.6";
+  disabled = python3.pkgs.pythonOlder "3.6";
 
-  src = fetchPypi {
+  src = python3.pkgs.fetchPypi {
     inherit pname version;
     sha256 = "03a079fe273f42336acdb5953ff5ce7578f93ca6a832b16c835fe337a1e2bd4a";
   };
 
-  nativeBuildInputs = [
+  nativeBuildInputs = with python3.pkgs; [
     pbr
   ];
 
-  propagatedBuildInputs = [
+  propagatedBuildInputs = with python3.pkgs; [
     pyelftools
   ];
 
   # integration tests require docker and networking
   disabledTestPaths = [ "tests/integration" ];
 
-  checkInputs = [
+  checkInputs = with python3.pkgs; [
     pretend
     pytestCheckHook
   ];
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cb038e1bea87..4ec5a54663da 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -804,7 +804,7 @@ in
 
   albert = libsForQt5.callPackage ../applications/misc/albert {};
 
-  auditwheel = python3Packages.callPackage ../tools/package-management/auditwheel { };
+  auditwheel = callPackage ../tools/package-management/auditwheel { };
 
   gobgp = callPackage ../tools/networking/gobgp { };
 
