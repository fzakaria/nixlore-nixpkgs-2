From: "ivanbrennan" <ivan.brennan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fly: remove writeText
Date: Sun, 28 Mar 2021 18:22:39 +0000
Message-ID: <117900.patch.0be7adbc6c88@nixpkgs.nixlore.dev>
In-Reply-To: <117900@nixpkgs.nixlore.dev>
References: <117900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117900/commits/0be7adbc6c885a3a63529d75888cfd89d5dae381
X-GitHub-Login: ivanbrennan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The writeText argument is unused. It was originally used to copy a bash
completion script into the derivation, but a different approach was
chosen, and I simply forgot to remove the writeText argument.

https://github.com/NixOS/nixpkgs/commit/78013b4ecc420313863b45fc227021a316833a67
https://github.com/NixOS/nixpkgs/pull/64714#discussion_r303216977
---
 pkgs/development/tools/continuous-integration/fly/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/continuous-integration/fly/default.nix b/pkgs/development/tools/continuous-integration/fly/default.nix
index 91c494f73123..895d12ecb4d7 100644
--- a/pkgs/development/tools/continuous-integration/fly/default.nix
+++ b/pkgs/development/tools/continuous-integration/fly/default.nix
@@ -1,4 +1,4 @@
-{ buildGoModule, fetchFromGitHub, stdenv, lib, writeText }:
+{ buildGoModule, fetchFromGitHub, stdenv, lib }:
 
 buildGoModule rec {
   pname = "fly";
