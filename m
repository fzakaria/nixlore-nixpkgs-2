From: "Malo Bourgon" <mbourgon@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.libcst: fix build on darwin
Date: Wed, 13 Apr 2022 23:59:19 +0000
Message-ID: <168560.patch.8288609ff449@nixpkgs.nixlore.dev>
In-Reply-To: <168560@nixpkgs.nixlore.dev>
References: <168560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168560/commits/8288609ff44975969e3503072fa4295ce2a1b166
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/libcst/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/libcst/default.nix b/pkgs/development/python-modules/libcst/default.nix
index 86b546289bbe..ccd12e4aaae3 100644
--- a/pkgs/development/python-modules/libcst/default.nix
+++ b/pkgs/development/python-modules/libcst/default.nix
@@ -1,8 +1,10 @@
 { lib
+, stdenv
 , buildPythonPackage
 , dataclasses
 , fetchFromGitHub
 , hypothesis
+, libiconv
 , pytestCheckHook
 , python
 , pythonOlder
@@ -51,6 +53,8 @@ buildPythonPackage rec {
     rustPlatform.cargoSetupHook
   ] ++ (with rustPlatform; [ rust.cargo rust.rustc ]);
 
+  buildInputs = lib.optionals stdenv.isDarwin [ libiconv ];
+
   propagatedBuildInputs = [
     hypothesis
     typing-extensions
