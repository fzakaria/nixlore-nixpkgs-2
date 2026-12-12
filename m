From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] proton-pass: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 22:42:32 +0000
Message-ID: <601565.patch.4d460a9a7a24@nixpkgs.nixlore.dev>
In-Reply-To: <601565@nixpkgs.nixlore.dev>
References: <601565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601565/commits/4d460a9a7a247045db6402eb7e1321042f7a18c1
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/proton-pass/darwin.nix | 6 ++++++
 pkgs/by-name/pr/proton-pass/linux.nix  | 3 +++
 2 files changed, 9 insertions(+)

diff --git a/pkgs/by-name/pr/proton-pass/darwin.nix b/pkgs/by-name/pr/proton-pass/darwin.nix
index 6c5d2afa3dc2..c9df7f150a10 100644
--- a/pkgs/by-name/pr/proton-pass/darwin.nix
+++ b/pkgs/by-name/pr/proton-pass/darwin.nix
@@ -1,6 +1,7 @@
 {
   stdenv,
   undmg,
+  bashNonInteractive,
   pname,
   version,
   passthru,
@@ -17,8 +18,13 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = passthru.sources.${stdenv.hostPlatform.system};
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ undmg ];
 
+  buildInputs = [ bashNonInteractive ]; # Shebang of uninstall.sh
+
   sourceRoot = ".";
 
   installPhase = ''
diff --git a/pkgs/by-name/pr/proton-pass/linux.nix b/pkgs/by-name/pr/proton-pass/linux.nix
index ad7614c2d1aa..9a8559442cdf 100644
--- a/pkgs/by-name/pr/proton-pass/linux.nix
+++ b/pkgs/by-name/pr/proton-pass/linux.nix
@@ -19,6 +19,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     meta
     ;
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     dpkg
     makeWrapper
