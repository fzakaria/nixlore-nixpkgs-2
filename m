From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] git-fast-export: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 21:27:28 +0000
Message-ID: <602052.patch.d9f149a71616@nixpkgs.nixlore.dev>
In-Reply-To: <602052@nixpkgs.nixlore.dev>
References: <602052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602052/commits/d9f149a716160ee4a4223cb114754c93d5effd4d
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-fast-export/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gi/git-fast-export/package.nix b/pkgs/by-name/gi/git-fast-export/package.nix
index 148979231af0..9e29e61d607f 100644
--- a/pkgs/by-name/gi/git-fast-export/package.nix
+++ b/pkgs/by-name/gi/git-fast-export/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  bashNonInteractive,
   gitMinimal,
   mercurial,
   makeWrapper,
@@ -20,11 +21,15 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-8bZXTW0dKdkd49KGUyHl+cdmYqUtppzkwV1cLJsUzWE=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     gitMinimal
     makeWrapper
   ];
   buildInputs = [
+    bashNonInteractive # Shebangs of hg-fast-export.sh and hg-reset.sh
     mercurial.python
     mercurial
   ];
@@ -50,10 +55,10 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   doInstallCheck = true;
-  # deliberately not adding git or hg into nativeInstallCheckInputs - package should
-  # be able to work without them in runtime env
+  # git and hg only set up the test repositories - package should be able to
+  # work without them in runtime env
 
-  nativeCheckInputs = [
+  nativeInstallCheckInputs = [
     gitMinimal
     mercurial
   ];
