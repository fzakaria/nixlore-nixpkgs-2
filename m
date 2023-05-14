From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python310Packages.llfuse: use pyproject format
Date: Sun, 14 May 2023 03:26:31 +0000
Message-ID: <231781.patch.5c75a4ef8125@nixpkgs.nixlore.dev>
In-Reply-To: <231781@nixpkgs.nixlore.dev>
References: <231781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231781/commits/5c75a4ef812579d0b1a708c3834e046f4d242ce3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/llfuse/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/llfuse/default.nix b/pkgs/development/python-modules/llfuse/default.nix
index e88dc9b049a7..04801eae96eb 100644
--- a/pkgs/development/python-modules/llfuse/default.nix
+++ b/pkgs/development/python-modules/llfuse/default.nix
@@ -8,6 +8,7 @@
 , pkg-config
 , pytestCheckHook
 , python
+, setuptools
 , which
 }:
 
@@ -15,6 +16,8 @@ buildPythonPackage rec {
   pname = "llfuse";
   version = "1.4.3";
 
+  format = "pyproject";
+
   disabled = pythonOlder "3.5";
 
   src = fetchFromGitHub {
@@ -24,7 +27,7 @@ buildPythonPackage rec {
     hash = "sha256-37l6HrAKrXtEhlWTIdlw3L6wCGeOA7IW/aaJn3wf4QY=";
   };
 
-  nativeBuildInputs = [ cython pkg-config ];
+  nativeBuildInputs = [ cython pkg-config setuptools ];
 
   buildInputs = [ fuse ];
 
