From: "Elliot Cameron" <elliot@polychainlabs.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ansible-lint: 5.0.8 -> 5.1.2
Date: Mon, 30 Aug 2021 14:17:20 +0000
Message-ID: <136190.patch.284e552567dd@nixpkgs.nixlore.dev>
In-Reply-To: <136190@nixpkgs.nixlore.dev>
References: <136190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136190/commits/284e552567ddbb14b9ebd81eb0395ccea773eefc
X-GitHub-Login: elliot-u410
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ansible-lint/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ansible-lint/default.nix b/pkgs/development/python-modules/ansible-lint/default.nix
index eec3b5cc813e..83bbc20c9a9b 100644
--- a/pkgs/development/python-modules/ansible-lint/default.nix
+++ b/pkgs/development/python-modules/ansible-lint/default.nix
@@ -1,4 +1,5 @@
 { lib
+, stdenv
 , buildPythonPackage
 , isPy27
 , fetchPypi
@@ -18,13 +19,13 @@
 
 buildPythonPackage rec {
   pname = "ansible-lint";
-  version = "5.0.8";
+  version = "5.1.2";
   disabled = isPy27;
   format = "pyproject";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-tnuWKEB66bwVuwu3H3mHG99ZP+/msGhMDMRL5fyQgD8=";
+    sha256 = "sha256:0ifwic5sdf9140z296vbprgkx7v46v80xdrvr6m71w749a9bwyvz";
   };
 
   nativeBuildInputs = [
@@ -78,6 +79,8 @@ buildPythonPackage rec {
     ln -s ../roles examples/playbooks/roles
   '';
 
+  doCheck = !stdenv.isDarwin;
+
   disabledTests = [
     # requires network
     "test_prerun_reqs_v1"
