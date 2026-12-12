From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] vivify: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 22:51:40 +0000
Message-ID: <601573.patch.1d37a9772d31@nixpkgs.nixlore.dev>
In-Reply-To: <601573@nixpkgs.nixlore.dev>
References: <601573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601573/commits/1d37a9772d31d6cc905719605fb269cda3fdf5c0
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vivify/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/vi/vivify/package.nix b/pkgs/by-name/vi/vivify/package.nix
index cfa5c6d23b4b..d988feedb89b 100644
--- a/pkgs/by-name/vi/vivify/package.nix
+++ b/pkgs/by-name/vi/vivify/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  bashNonInteractive,
   nix-update-script,
   fetchYarnDeps,
   fetchFromGitHub,
@@ -56,6 +57,9 @@ stdenv.mkDerivation (finalAttrs: {
       }
   '';
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     yarnConfigHook
     npmHooks.npmInstallHook
@@ -65,6 +69,9 @@ stdenv.mkDerivation (finalAttrs: {
     file
   ];
 
+  # Shebang of the wrapped viv
+  buildInputs = [ bashNonInteractive ];
+
   # Stripping 'unneeded symbols' causes vivify-server executable to break
   # (segmentation fault)
   dontStrip = true;
