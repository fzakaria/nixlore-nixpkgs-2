From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aioftp: skip pasv-mode test on darwin
Date: Sat, 28 May 2022 19:42:19 +0000
Message-ID: <175184.patch.53544f8d640e@nixpkgs.nixlore.dev>
In-Reply-To: <175184@nixpkgs.nixlore.dev>
References: <175184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175184/commits/53544f8d640e4806c968a6d6b9f567cd1fc7fb11
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit cd07879440037c58de8f9523476abb4516e553b0)
---
 pkgs/development/python-modules/aioftp/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/aioftp/default.nix b/pkgs/development/python-modules/aioftp/default.nix
index 4ef05d27d991..77b1d34b6a92 100644
--- a/pkgs/development/python-modules/aioftp/default.nix
+++ b/pkgs/development/python-modules/aioftp/default.nix
@@ -1,4 +1,5 @@
 { lib
+, stdenv
 , async-timeout
 , buildPythonPackage
 , fetchPypi
@@ -32,6 +33,11 @@ buildPythonPackage rec {
     trustme
   ];
 
+  disabledTests = lib.optionals stdenv.isDarwin [
+    # uses 127.0.0.2, which macos doesn't like
+    "test_pasv_connection_pasv_forced_response_address"
+  ];
+
   pythonImportsCheck = [
     "aioftp"
   ];
