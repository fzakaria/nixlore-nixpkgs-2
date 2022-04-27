From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] config.strictDepsByDefault: init option
Date: Wed, 27 Apr 2022 14:55:04 +0000
Message-ID: <170638.patch.d76021402d59@nixpkgs.nixlore.dev>
In-Reply-To: <170638@nixpkgs.nixlore.dev>
References: <170638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170638/commits/d76021402d59e49c88c7281343603cef71cba2f0
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so i won't have to change make-derivation.nix when i wan't to make this
true
---
 pkgs/stdenv/generic/make-derivation.nix | 2 +-
 pkgs/top-level/config.nix               | 4 ++++
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 8749e8b75552..edfb43f7cd07 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -69,7 +69,7 @@ in
 , doInstallCheck ? config.doCheckByDefault or false
 
 , # TODO(@Ericson2314): Make always true and remove
-  strictDeps ? stdenv.hostPlatform != stdenv.buildPlatform
+  strictDeps ? if config.strictDepsByDefault then true else stdenv.hostPlatform != stdenv.buildPlatform
 , meta ? {}
 , passthru ? {}
 , pos ? # position used in error messages and for meta.position
diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
index 948eb5ef9b72..98e87d7f5ace 100644
--- a/pkgs/top-level/config.nix
+++ b/pkgs/top-level/config.nix
@@ -32,6 +32,10 @@ let
       feature = "run <literal>checkPhase</literal> by default";
     };
 
+    strictDepsByDefault = mkMassRebuild {
+      feature = "set <literal>strictDeps</literal> to true by default";
+    };
+
     allowAliases = mkOption {
       type = types.bool;
       default = true;
