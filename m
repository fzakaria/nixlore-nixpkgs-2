From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.tokenizers: add Security for darwin
Date: Tue, 24 May 2022 21:24:43 +0000
Message-ID: <174322.patch.73aa9f07ee61@nixpkgs.nixlore.dev>
In-Reply-To: <174322@nixpkgs.nixlore.dev>
References: <174322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174322/commits/73aa9f07ee612cd8ab1f55dc9743a5015e8bd3b0
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tokenizers/default.nix | 2 ++
 pkgs/top-level/python-packages.nix                     | 4 +++-
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/tokenizers/default.nix b/pkgs/development/python-modules/tokenizers/default.nix
index 89d2801e756c..2ff5c452a173 100644
--- a/pkgs/development/python-modules/tokenizers/default.nix
+++ b/pkgs/development/python-modules/tokenizers/default.nix
@@ -12,6 +12,7 @@
 , pythonOlder
 , requests
 , rustPlatform
+, Security
 , setuptools-rust
 }:
 
@@ -89,6 +90,7 @@ buildPythonPackage rec {
     openssl
   ] ++ lib.optionals stdenv.isDarwin [
     libiconv
+    Security
   ];
 
   propagatedBuildInputs = [
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e3c83361afc6..4bc7b4454fe0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10358,7 +10358,9 @@ in {
 
   token-bucket = callPackage ../development/python-modules/token-bucket { };
 
-  tokenizers = toPythonModule (callPackage ../development/python-modules/tokenizers { });
+  tokenizers = callPackage ../development/python-modules/tokenizers {
+    inherit (pkgs.darwin.apple_sdk.frameworks) Security;
+  };
 
   tokenize-rt = toPythonModule (callPackage ../development/python-modules/tokenize-rt { });
 
