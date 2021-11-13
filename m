From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.build: skip test failing on darwin
Date: Sat, 13 Nov 2021 15:43:26 +0000
Message-ID: <145765.patch.7c6bd2bc4597@nixpkgs.nixlore.dev>
In-Reply-To: <145765@nixpkgs.nixlore.dev>
References: <145765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145765/commits/7c6bd2bc4597585e3bf26d65ad514cd2d663a07b
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/build/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/build/default.nix b/pkgs/development/python-modules/build/default.nix
index 9b02160dc4e0..70693133b52f 100644
--- a/pkgs/development/python-modules/build/default.nix
+++ b/pkgs/development/python-modules/build/default.nix
@@ -1,4 +1,5 @@
 { lib
+, stdenv
 , buildPythonPackage
 , fetchFromGitHub
 , filelock
@@ -56,6 +57,9 @@ buildPythonPackage rec {
     "test_default_pip_is_never_too_old"
     "test_build"
     "test_init"
+  ] ++ lib.optionals stdenv.isDarwin [
+    # expects Apple's python and its quirks
+    "test_can_get_venv_paths_with_conflicting_default_scheme"
   ];
 
   pythonImportsCheck = [ "build" ];
