From: "Isidor Zeuner" <nix@quidecco.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] grpc: simplify code
Date: Tue, 19 Sep 2023 08:27:17 +0000
Message-ID: <256057.patch.e62e7922830c@nixpkgs.nixlore.dev>
In-Reply-To: <256057@nixpkgs.nixlore.dev>
References: <256057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256057/commits/e62e7922830ce9799d1655b910f20640e3e7bf23
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/grpc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/grpc/default.nix b/pkgs/development/libraries/grpc/default.nix
index 86b08f704bd6..0532907ac153 100644
--- a/pkgs/development/libraries/grpc/default.nix
+++ b/pkgs/development/libraries/grpc/default.nix
@@ -95,9 +95,9 @@ stdenv.mkDerivation rec {
   '';
 
   env.NIX_CFLAGS_COMPILE = lib.concatStringsSep " " (
-    [ ] ++ lib.lists.optionals stdenv.cc.isClang [
+    lib.optionals stdenv.cc.isClang [
       "-Wno-error=unknown-warning-option"
-    ] ++ lib.lists.optionals stdenv.isAarch64 [
+    ] ++ lib.optionals stdenv.isAarch64 [
       "-Wno-error=format-security"
     ]
   );
