From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3.pkgs.pydantic-core: add libiconv on darwin
Date: Tue, 08 Aug 2023 16:23:38 +0000
Message-ID: <247964.patch.255787a6a48b@nixpkgs.nixlore.dev>
In-Reply-To: <247964@nixpkgs.nixlore.dev>
References: <247964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247964/commits/255787a6a48b087257ff964b9ade998e05f260bc
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pydantic-core/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pydantic-core/default.nix b/pkgs/development/python-modules/pydantic-core/default.nix
index c61a060fd432..7826712acb6e 100644
--- a/pkgs/development/python-modules/pydantic-core/default.nix
+++ b/pkgs/development/python-modules/pydantic-core/default.nix
@@ -1,9 +1,11 @@
-{ lib
+{ stdenv
+, lib
 , buildPythonPackage
 , fetchFromGitHub
 , cargo
 , rustPlatform
 , rustc
+, libiconv
 , typing-extensions
 , pytestCheckHook
 , hypothesis
@@ -40,6 +42,10 @@ buildPythonPackage rec {
     typing-extensions
   ];
 
+  buildInputs = lib.optionals stdenv.isDarwin [
+    libiconv
+  ];
+
   propagatedBuildInputs = [
     typing-extensions
   ];
