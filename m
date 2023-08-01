From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 098/100] python3.pkgs.ninja-python: add build dependencies
Date: Tue, 01 Aug 2023 09:34:31 +0000
Message-ID: <246529.patch.3948f176cef9@nixpkgs.nixlore.dev>
In-Reply-To: <246529@nixpkgs.nixlore.dev>
References: <246529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246529/commits/3948f176cef934a3f0951f783224363aeec99493
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ninja/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/ninja/default.nix b/pkgs/development/python-modules/ninja/default.nix
index d3ab12c29a55..d18008654d6a 100644
--- a/pkgs/development/python-modules/ninja/default.nix
+++ b/pkgs/development/python-modules/ninja/default.nix
@@ -3,10 +3,12 @@
 , fetchFromGitHub
 , fetchurl
 , cmake
+, setuptools
 , setuptools-scm
 , scikit-build
 , pytestCheckHook
 , pytest-virtualenv
+, wheel
 }:
 let
   # these must match NinjaUrls.cmake
@@ -53,7 +55,9 @@ buildPythonPackage rec {
   dontUseCmakeConfigure = true;
 
   nativeBuildInputs = [
+    setuptools
     setuptools-scm
+    wheel
     scikit-build
     cmake
   ];
