From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 076/100] python3.pkgs.in-place: add build dependencies and fix constraints
Date: Tue, 01 Aug 2023 09:34:09 +0000
Message-ID: <246529.patch.092974762c5c@nixpkgs.nixlore.dev>
In-Reply-To: <246529@nixpkgs.nixlore.dev>
References: <246529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246529/commits/092974762c5c6615456aaa35b3a24d64c9324a18
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/in-place/default.nix | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/in-place/default.nix b/pkgs/development/python-modules/in-place/default.nix
index 0acfbac481f6..f611f89b89ad 100644
--- a/pkgs/development/python-modules/in-place/default.nix
+++ b/pkgs/development/python-modules/in-place/default.nix
@@ -1,8 +1,10 @@
 { buildPythonPackage
 , fetchFromGitHub
+, fetchpatch
 , lib
 , pytestCheckHook
 , setuptools
+, wheel
 }:
 
 buildPythonPackage rec {
@@ -14,15 +16,24 @@ buildPythonPackage rec {
     owner = "jwodder";
     repo = "inplace";
     rev = "v${version}";
-    sha256 = "1w6q3d0gqz4mxvspd08l1nhsrw6rpzv1gnyj4ckx61b24f84p5gk";
+    hash = "sha256-85VLkCNiBdMnI9LbF/a/2fCsoQ0UgXb17pV8/EAb2PA=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "remove-wheel-dependency-constraint.patch";
+      url = "https://github.com/jwodder/inplace/commit/3b5910afc6764d7c563a3cab511336a246e23000.patch";
+      hash = "sha256-ssePCVlJuHPJpPyFET3FnnWRlslLnZbnfn42g52yVN4=";
+    })
+  ];
+
   postPatch = ''
     substituteInPlace tox.ini --replace "--cov=in_place --no-cov-on-fail" ""
   '';
 
   nativeBuildInputs = [
     setuptools
+    wheel
   ];
 
   nativeCheckInputs = [ pytestCheckHook ];
