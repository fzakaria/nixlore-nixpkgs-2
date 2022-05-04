From: "Pontus Stenetorp" <pontus@stenetorp.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hare: run test suite
Date: Wed, 04 May 2022 09:26:13 +0000
Message-ID: <171512.patch.3ea13a6f5553@nixpkgs.nixlore.dev>
In-Reply-To: <171512@nixpkgs.nixlore.dev>
References: <171512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171512/commits/3ea13a6f55531faf8b0fb8a429c674dc277809fa
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/hare/hare.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/compilers/hare/hare.nix b/pkgs/development/compilers/hare/hare.nix
index 4effebf0f84a..f5c0cd8e405f 100644
--- a/pkgs/development/compilers/hare/hare.nix
+++ b/pkgs/development/compilers/hare/hare.nix
@@ -68,6 +68,8 @@ stdenv.mkDerivation rec {
     "PREFIX=${placeholder "out"}"
   ];
 
+  doCheck = true;
+
   postInstall =
     let
       binPath = lib.makeBinPath [
