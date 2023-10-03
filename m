From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python312Packages.cffi: enable PEP517
Date: Tue, 03 Oct 2023 12:00:17 +0000
Message-ID: <258785.patch.72e16d975c1f@nixpkgs.nixlore.dev>
In-Reply-To: <258785@nixpkgs.nixlore.dev>
References: <258785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258785/commits/72e16d975c1fa213209b0cbb1cbb64d45828e649
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cffi/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/cffi/default.nix b/pkgs/development/python-modules/cffi/default.nix
index 4486512ccdeb..6f7fbaa2bd7f 100644
--- a/pkgs/development/python-modules/cffi/default.nix
+++ b/pkgs/development/python-modules/cffi/default.nix
@@ -7,6 +7,7 @@
 , pytestCheckHook
 , libffi
 , pkg-config
+, setuptools
 , pycparser
 , pythonAtLeast
 }:
@@ -14,6 +15,7 @@
 if isPyPy then null else buildPythonPackage rec {
   pname = "cffi";
   version = "1.16.0";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
@@ -50,7 +52,7 @@ if isPyPy then null else buildPythonPackage rec {
 
   buildInputs = [ libffi ];
 
-  nativeBuildInputs = [ pkg-config ];
+  nativeBuildInputs = [ pkg-config setuptools ];
 
   propagatedBuildInputs = [ pycparser ];
 
