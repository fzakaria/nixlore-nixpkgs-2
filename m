From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cryptography: 50.0.2 -> 51.0.1
Date: Sun, 13 Dec 2026 21:59:18 +0000
Message-ID: <602068.patch.000cee2d33fb@nixpkgs.nixlore.dev>
In-Reply-To: <602068@nixpkgs.nixlore.dev>
References: <602068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602068/commits/000cee2d33fb6c06513e1f526d07596f36a9714e
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pyca/cryptography/compare/50.0.2...51.0.1

Changelog: https://cryptography.io/en/latest/changelog/#v51-0-1
---
 pkgs/development/python-modules/cryptography/default.nix | 6 +++---
 pkgs/development/python-modules/cryptography/vectors.nix | 2 +-
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/cryptography/default.nix b/pkgs/development/python-modules/cryptography/default.nix
index 275e5446b0ed..62e28260880e 100644
--- a/pkgs/development/python-modules/cryptography/default.nix
+++ b/pkgs/development/python-modules/cryptography/default.nix
@@ -21,19 +21,19 @@
 
 buildPythonPackage rec {
   pname = "cryptography";
-  version = "50.0.2";
+  version = "51.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pyca";
     repo = "cryptography";
     tag = version;
-    hash = "sha256-FbJ3dCur3P7tf6Y617KuX0Gp9ptIlxIlZ7C9GYCoCe0=";
+    hash = "sha256-NEh34HBwPTOPZ5mZIS0Z846oeIOuUApioP3GYpr1p3s=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit pname version src;
-    hash = "sha256-OUfcs3MIoEwUx1BQV1ZYnAx9IDEbQUWEaeddwK0LLmQ=";
+    hash = "sha256-+yTF8NYIBZzeQY2DdHeQWKLHNGq3y0ZpZGStXvfzKI4=";
   };
 
   postPatch = ''
diff --git a/pkgs/development/python-modules/cryptography/vectors.nix b/pkgs/development/python-modules/cryptography/vectors.nix
index 345c0a3da589..0b799583e27b 100644
--- a/pkgs/development/python-modules/cryptography/vectors.nix
+++ b/pkgs/development/python-modules/cryptography/vectors.nix
@@ -15,7 +15,7 @@ buildPythonPackage rec {
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail 'uv_build>=0.7.19,<0.13.0' uv_build
+      --replace-fail 'uv_build>=0.7.19,<0.14.0' uv_build
   '';
 
   build-system = [ uv-build ];
