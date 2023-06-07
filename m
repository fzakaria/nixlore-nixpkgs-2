From: "thomasjm" <tom@codedown.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] Address review nits
Date: Wed, 07 Jun 2023 07:20:20 +0000
Message-ID: <236407.patch.6746990af2c4@nixpkgs.nixlore.dev>
In-Reply-To: <236407@nixpkgs.nixlore.dev>
References: <236407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236407/commits/6746990af2c4a1f25f7d1b9d00120dbb4553ae2a
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/evcxr/evcxr.nix        | 4 ++--
 pkgs/development/interpreters/evcxr/withPackages.nix | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/interpreters/evcxr/evcxr.nix b/pkgs/development/interpreters/evcxr/evcxr.nix
index 8de09f1792ba..e075fc033c6f 100644
--- a/pkgs/development/interpreters/evcxr/evcxr.nix
+++ b/pkgs/development/interpreters/evcxr/evcxr.nix
@@ -23,10 +23,10 @@ rustPlatform.buildRustPackage rec {
     owner = "google";
     repo = "evcxr";
     rev = "v${version}";
-    sha256 = "sha256-s8zM1vxEeJYcRek1rqUmrBfvB2zCAF3iLG8UVA7WABI=";
+    hash = "sha256-s8zM1vxEeJYcRek1rqUmrBfvB2zCAF3iLG8UVA7WABI=";
   };
 
-  cargoSha256 = "sha256-wMo5Fq6aMiE6kg8mZoz1T3KPwKSdJcej83MB+/GRM5w=";
+  cargoHash = "sha256-wMo5Fq6aMiE6kg8mZoz1T3KPwKSdJcej83MB+/GRM5w=";
 
   RUST_SRC_PATH = "${rustPlatform.rustLibSrc}";
 
diff --git a/pkgs/development/interpreters/evcxr/withPackages.nix b/pkgs/development/interpreters/evcxr/withPackages.nix
index f196e29c615a..8f56a368f656 100644
--- a/pkgs/development/interpreters/evcxr/withPackages.nix
+++ b/pkgs/development/interpreters/evcxr/withPackages.nix
@@ -54,7 +54,7 @@ let
 
     # Set up HOME with cargo config
     mkdir -p home/.cargo
-    export HOME=$(pwd)/home
+    export HOME="$(pwd)/home"
     cat <<EOT >> home/.cargo/config
     [source.crates-io]
     local-registry = "$(pwd)/index_base"
@@ -89,7 +89,7 @@ let
 
 in
 
-rec {
+{
   inherit cratesIndex;
 
   inherit allPackageNames;
