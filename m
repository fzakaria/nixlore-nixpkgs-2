From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] argc: 1.1.0 -> 1.2.0
Date: Tue, 23 May 2023 02:38:00 +0000
Message-ID: <233527.patch.cfae366324b4@nixpkgs.nixlore.dev>
In-Reply-To: <233527@nixpkgs.nixlore.dev>
References: <233527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233527/commits/cfae366324b4f322088e8728a1ebd2f374a8554d
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/sigoden/argc/compare/v1.1.0...v1.2.0

Changelog: https://github.com/sigoden/argc/releases/tag/v1.2.0
---
 pkgs/development/tools/argc/default.nix | 23 ++++++++++++++---------
 1 file changed, 14 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/tools/argc/default.nix b/pkgs/development/tools/argc/default.nix
index d87863a79b9c..853030a025f8 100644
--- a/pkgs/development/tools/argc/default.nix
+++ b/pkgs/development/tools/argc/default.nix
@@ -2,28 +2,33 @@
 , rustPlatform
 , fetchFromGitHub
 , installShellFiles
-, rust
-, stdenv
+, fetchpatch
 }:
 
 rustPlatform.buildRustPackage rec {
   pname = "argc";
-  version = "1.1.0";
+  version = "1.2.0";
 
   src = fetchFromGitHub {
     owner = "sigoden";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-db75OoFmsR03lK99vGg8+fHJENOyoDFo+uqQJNYmI9M=";
+    hash = "sha256-sJINgB1cGtqLPl2RmwgChwnSrJL5TWu5AU6hfLhvmE4=";
   };
 
-  cargoHash = "sha256-6TC4RWDcg4el+jkq8Jal0k+2sdNsjMkMYqP/b9wP5mU=";
+  cargoHash = "sha256-HrmqARhEKlAjrW6QieVEEKkfda6R69oLcG/6fd3rvWM=";
 
-  nativeBuildInputs = [ installShellFiles ];
+  patches = [
+    # tests make the assumption that the compiled binary is in target/debug,
+    # which fails since `cargoBuildHook` uses `--release` and `--target`
+    (fetchpatch {
+      name = "fix-tests-with-release-or-target";
+      url = "https://github.com/sigoden/argc/commit/a4f2db46e27cad14d3251ef0b25b6f2ea9e70f0e.patch";
+      hash = "sha256-bsHSo11/RVstyzdg0BKFhjuWUTLdKO4qsWIOjTTi+HQ=";
+    })
+  ];
 
-  preCheck = ''
-    export PATH=target/${rust.toRustTarget stdenv.hostPlatform}/release:$PATH
-  '';
+  nativeBuildInputs = [ installShellFiles ];
 
   postInstall = ''
     installShellCompletion --cmd argc \
