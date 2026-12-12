From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] javacc: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 20:24:23 +0000
Message-ID: <601527.patch.3c62de7ff902@nixpkgs.nixlore.dev>
In-Reply-To: <601527@nixpkgs.nixlore.dev>
References: <601527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601527/commits/3c62de7ff902b42c3991e7d26ffd05de3389fae0
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ja/javacc/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/ja/javacc/package.nix b/pkgs/by-name/ja/javacc/package.nix
index 50e4579a55d5..b42c02c509e0 100644
--- a/pkgs/by-name/ja/javacc/package.nix
+++ b/pkgs/by-name/ja/javacc/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   ant,
+  bashNonInteractive,
   jdk8,
   jre8,
   makeWrapper,
@@ -25,6 +26,9 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-nDJvKIbJc23Tvfn7Zqvt5tDDffNf4KQ0juGQQCZ+i1c=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     ant
     jdk
@@ -32,6 +36,9 @@ stdenv.mkDerivation (finalAttrs: {
     stripJavaArchivesHook
   ];
 
+  # Shebangs of javacc, jjdoc, jjtree and jjrun
+  buildInputs = [ bashNonInteractive ];
+
   buildPhase = ''
     runHook preBuild
     ant jar
