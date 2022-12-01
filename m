From: "Shadaj Laddad" <shadaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] racket: mark as unbroken on darwin
Date: Thu, 01 Dec 2022 00:57:37 +0000
Message-ID: <203842.patch.bb50c3162daa@nixpkgs.nixlore.dev>
In-Reply-To: <203842@nixpkgs.nixlore.dev>
References: <203842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203842/commits/bb50c3162daac0bbcfb5d7015cb232e664547540
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#203587 fixed failures on darwin, so the package now builds fine

(cherry picked from commit 3b1c417a3f493850b0a6d08cdf87aa0d205050f0)
---
 pkgs/development/interpreters/racket/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/interpreters/racket/default.nix b/pkgs/development/interpreters/racket/default.nix
index 41e196d00fb5..577f4c0fcf2c 100644
--- a/pkgs/development/interpreters/racket/default.nix
+++ b/pkgs/development/interpreters/racket/default.nix
@@ -136,7 +136,6 @@ stdenv.mkDerivation rec {
   enableParallelBuilding = false;
 
   meta = with lib; {
-    broken = stdenv.isDarwin;
     description = "A programmable programming language";
     longDescription = ''
       Racket is a full-spectrum programming language. It goes beyond
