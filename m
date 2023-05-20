From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.json-stream-rs-tokenizer: fix darwin build
Date: Sat, 20 May 2023 20:51:40 +0000
Message-ID: <233094.patch.2af04a503f8c@nixpkgs.nixlore.dev>
In-Reply-To: <233094@nixpkgs.nixlore.dev>
References: <233094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233094/commits/2af04a503f8c75cf30d60b1b3ce600db39a225f5
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/json-stream-rs-tokenizer/default.nix     | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/json-stream-rs-tokenizer/default.nix b/pkgs/development/python-modules/json-stream-rs-tokenizer/default.nix
index 513bf89cfc04..299a526dfdd7 100644
--- a/pkgs/development/python-modules/json-stream-rs-tokenizer/default.nix
+++ b/pkgs/development/python-modules/json-stream-rs-tokenizer/default.nix
@@ -1,8 +1,10 @@
 { lib
+, stdenv
 , buildPythonPackage
 , fetchFromGitHub
 , rustPlatform
 , cargo
+, darwin
 , rustc
 , setuptools-rust
 , json-stream-rs-tokenizer
@@ -38,6 +40,10 @@ buildPythonPackage rec {
     rustc
   ];
 
+  buildInputs = lib.optionals stdenv.isDarwin [
+    darwin.libiconv
+  ];
+
   # Tests depend on json-stream, which depends on this package.
   # To avoid infinite recursion, we only enable tests when building passthru.tests.
   doCheck = false;
