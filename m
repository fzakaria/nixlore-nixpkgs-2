From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages: restore warning, but fix tests
Date: Thu, 28 Apr 2022 14:57:46 +0000
Message-ID: <170786.patch.acc0931de1f5@nixpkgs.nixlore.dev>
In-Reply-To: <170786@nixpkgs.nixlore.dev>
References: <170786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170786/commits/acc0931de1f5420bbb0c73d1cc816a6e254b1c79
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/chainer/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/chainer/default.nix b/pkgs/development/python-modules/chainer/default.nix
index af707893f6ba..79260173c547 100644
--- a/pkgs/development/python-modules/chainer/default.nix
+++ b/pkgs/development/python-modules/chainer/default.nix
@@ -16,10 +16,6 @@ buildPythonPackage rec {
     sha256 = "1n07zjzc4g92m1sbgxvnansl0z00y4jnhma2mw06vnahs7s9nrf6";
   };
 
-  postPatch = ''
-    substituteInPlace chainer/_version.py --replace ",<8.0.0" ""
-  '';
-
   checkInputs = [
     pytestCheckHook
     mock
@@ -34,6 +30,11 @@ buildPythonPackage rec {
 
   pytestFlagsArray = [ "tests/chainer_tests/utils_tests" ];
 
+  # cf. https://github.com/chainer/chainer/issues/8621
+  preCheck = ''
+    export CHAINER_WARN_VERSION_MISMATCH=0
+  '';
+
   disabledTests = [
     "gpu"
     "cupy"
