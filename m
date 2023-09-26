From: =?utf-8?q?Andr=C3=A9_Silva?= <123550+andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] polkadot: apply suggestions from code review
Date: Tue, 26 Sep 2023 10:00:53 +0000
Message-ID: <257419.patch.6caacd0d8143@nixpkgs.nixlore.dev>
In-Reply-To: <257419@nixpkgs.nixlore.dev>
References: <257419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257419/commits/6caacd0d8143f2c871ff337783237d62c60ff99d
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: asymmetric <lorenzo@mailbox.org>
---
 pkgs/applications/blockchains/polkadot/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/blockchains/polkadot/default.nix b/pkgs/applications/blockchains/polkadot/default.nix
index 9ab132c68456..1ed5d9819110 100644
--- a/pkgs/applications/blockchains/polkadot/default.nix
+++ b/pkgs/applications/blockchains/polkadot/default.nix
@@ -33,7 +33,7 @@ rustPlatform.buildRustPackage rec {
   };
 
   preBuild = ''
-    export SUBSTRATE_CLI_GIT_COMMIT_HASH=$(cat .git_commit)
+    export SUBSTRATE_CLI_GIT_COMMIT_HASH=$(< .git_commit)
     rm .git_commit
   '';
 
@@ -50,7 +50,7 @@ rustPlatform.buildRustPackage rec {
   cargoBuildFlags = [ "-p" "polkadot" ];
 
   # NOTE: tests currently fail to compile due to an issue with cargo-auditable
-  # and resolution of features flags, I think related to this:
+  # and resolution of features flags, potentially related to this:
   # https://github.com/rust-secure-code/cargo-auditable/issues/66
   doCheck = false;
 
