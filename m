From: "f0x52" <f0x@cthu.lu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] fortune: refactor CMake with NO_OFFENSIVE=true
Date: Sun, 01 May 2022 16:20:11 +0000
Message-ID: <171153.patch.249b6432b478@nixpkgs.nixlore.dev>
In-Reply-To: <171153@nixpkgs.nixlore.dev>
References: <171153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171153/commits/249b6432b478a6c652831dfdf67a4e8d38b4e281
X-GitHub-Login: f0x52
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/fortune/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/misc/fortune/default.nix b/pkgs/tools/misc/fortune/default.nix
index 988483fbd6a1..8b85b7e15e43 100644
--- a/pkgs/tools/misc/fortune/default.nix
+++ b/pkgs/tools/misc/fortune/default.nix
@@ -17,6 +17,7 @@ stdenv.mkDerivation rec {
 
   cmakeFlags = [
     "-DLOCALDIR=${placeholder "out"}/share/fortunes"
+    "-DNO_OFFENSIVE=true"
   ];
 
   patches = [ (builtins.toFile "not-a-game.patch" ''
