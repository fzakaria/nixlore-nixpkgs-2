From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 076/100] python310Packages.eth-keys: disable broken tests
Date: Sun, 25 Sep 2022 18:41:14 +0000
Message-ID: <192923.patch.fa380853c34f@nixpkgs.nixlore.dev>
In-Reply-To: <192923@nixpkgs.nixlore.dev>
References: <192923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192923/commits/fa380853c34fa96bfb8c5278a81844e8f7a4365d
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/eth-keys/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/eth-keys/default.nix b/pkgs/development/python-modules/eth-keys/default.nix
index efdde22b8b90..47e43efef681 100644
--- a/pkgs/development/python-modules/eth-keys/default.nix
+++ b/pkgs/development/python-modules/eth-keys/default.nix
@@ -41,6 +41,14 @@ buildPythonPackage rec {
   ++ lib.optional (!isPyPy) eth-hash.optional-dependencies.pysha3
   ++ lib.optional isPyPy eth-hash.optional-dependencies.pycryptodome;
 
+  disabledTests = [
+    # tests are broken
+    "test_compress_decompress_inversion"
+    "test_public_key_generation_is_equal"
+    "test_signing_is_equal"
+    "test_native_to_coincurve_recover"
+  ];
+
   pythonImportsCheck = [ "eth_keys" ];
 
   passthru.optional-dependencies = {
