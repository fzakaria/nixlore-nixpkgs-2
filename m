From: "Ivan Trubach" <mr.trubach@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] slsa-verifier,kind: do not set -trimpath explicitly
Date: Fri, 22 Sep 2023 20:44:05 +0000
Message-ID: <256761.patch.5d416dc3673a@nixpkgs.nixlore.dev>
In-Reply-To: <256761@nixpkgs.nixlore.dev>
References: <256761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256761/commits/5d416dc3673a5ee5a372c3fbc537494df9f07122
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We pass -trimpath when allowGoReference is false (default).
---
 pkgs/development/tools/kind/default.nix       | 1 -
 pkgs/tools/security/slsa-verifier/default.nix | 1 -
 2 files changed, 2 deletions(-)

diff --git a/pkgs/development/tools/kind/default.nix b/pkgs/development/tools/kind/default.nix
index cae88d5416e7..227d04c59517 100644
--- a/pkgs/development/tools/kind/default.nix
+++ b/pkgs/development/tools/kind/default.nix
@@ -19,7 +19,6 @@ buildGoModule rec {
   vendorHash = "sha256-J/sJd2LLMBr53Z3sGrWgnWA8Ry+XqqfCEObqFyUD96g=";
 
   CGO_ENABLED = 0;
-  GOFLAGS = [ "-trimpath" ];
   ldFlags = [ "-buildid=" "-w" ];
 
   doCheck = false;
diff --git a/pkgs/tools/security/slsa-verifier/default.nix b/pkgs/tools/security/slsa-verifier/default.nix
index 6e4d70787d84..4e93f484e284 100644
--- a/pkgs/tools/security/slsa-verifier/default.nix
+++ b/pkgs/tools/security/slsa-verifier/default.nix
@@ -18,7 +18,6 @@ buildGoModule rec {
 
   CGO_ENABLED = 0;
   GO111MODULE = "on";
-  GOFLAGS = "-trimpath";
 
   subPackages = [ "cli/slsa-verifier" ];
 
