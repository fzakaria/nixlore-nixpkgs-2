From: "Daniel Edgecumbe" <git@esotericnonsense.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libcst: fix python 3.6 support
Date: Mon, 04 Jan 2021 17:17:26 +0000
Message-ID: <108408.patch.900d187dd44f@nixpkgs.nixlore.dev>
In-Reply-To: <108408@nixpkgs.nixlore.dev>
References: <108408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108408/commits/900d187dd44f8f05ec3253873d908229c6a00cf6
X-GitHub-Login: esotericnonsense
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The 'dataclasses' module is a required dependency of libcst.
Python >= 3.7 include this module natively.
---
 pkgs/development/python-modules/libcst/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/libcst/default.nix b/pkgs/development/python-modules/libcst/default.nix
index e0ea0e332af6..f064c34e1586 100644
--- a/pkgs/development/python-modules/libcst/default.nix
+++ b/pkgs/development/python-modules/libcst/default.nix
@@ -1,5 +1,5 @@
 { lib, buildPythonPackage, fetchFromGitHub, pythonOlder, black, isort
-, pytestCheckHook, pyyaml, typing-extensions, typing-inspect }:
+, pytestCheckHook, pyyaml, typing-extensions, typing-inspect, dataclasses }:
 
 buildPythonPackage rec {
   pname = "libcst";
@@ -16,7 +16,8 @@ buildPythonPackage rec {
 
   disabled = pythonOlder "3.6";
 
-  propagatedBuildInputs = [ pyyaml typing-inspect ];
+  propagatedBuildInputs = [ pyyaml typing-inspect ]
+    ++ lib.optional (pythonOlder "3.7") dataclasses;
 
   checkInputs = [ black isort pytestCheckHook ];
 
