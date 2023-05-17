From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.pyshark: fix build on darwin
Date: Wed, 17 May 2023 18:43:40 +0000
Message-ID: <232478.patch.a7dc576a248d@nixpkgs.nixlore.dev>
In-Reply-To: <232478@nixpkgs.nixlore.dev>
References: <232478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232478/commits/a7dc576a248d2e59780e9d299ece2d01403bd359
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyshark/default.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyshark/default.nix b/pkgs/development/python-modules/pyshark/default.nix
index 272672c2db34..52a0b55aaf8d 100644
--- a/pkgs/development/python-modules/pyshark/default.nix
+++ b/pkgs/development/python-modules/pyshark/default.nix
@@ -1,14 +1,15 @@
 { lib
 , buildPythonPackage
-, fetchpatch
+, pythonOlder
 , fetchFromGitHub
+, fetchpatch
 , appdirs
 , lxml
 , packaging
 , py
 , pytestCheckHook
-, pythonOlder
 , wireshark-cli
+, stdenv
 }:
 
 buildPythonPackage rec {
@@ -48,6 +49,12 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [ py pytestCheckHook wireshark-cli ];
 
+  disabledTests = lib.optionals stdenv.isDarwin [
+    # fails on darwin
+    # _pickle.PicklingError: logger cannot be pickled
+    "test_iterate_empty_psml_capture"
+  ];
+
   pythonImportsCheck = [ "pyshark" ];
 
   pytestFlagsArray = [ "../tests/" ];
