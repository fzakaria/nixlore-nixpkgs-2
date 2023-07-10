From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] trealla: circumvent valgrind brokenness
Date: Mon, 10 Jul 2023 16:41:48 +0000
Message-ID: <242673.patch.b09ca769dd22@nixpkgs.nixlore.dev>
In-Reply-To: <242673@nixpkgs.nixlore.dev>
References: <242673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242673/commits/b09ca769dd22fd93729de128835db546fcd44ff1
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

trealla needs valgrind to be checked; however, valgrind does not build on all
platforms.
---
 pkgs/development/interpreters/trealla/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/trealla/default.nix b/pkgs/development/interpreters/trealla/default.nix
index 8d738691d38f..b33d2595d8a1 100644
--- a/pkgs/development/interpreters/trealla/default.nix
+++ b/pkgs/development/interpreters/trealla/default.nix
@@ -61,7 +61,7 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  doCheck = true;
+  doCheck = !valgrind.meta.broken;
 
   checkFlags = [
     "test"
