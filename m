From: "Jacob Moody" <moody@posixcafe.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] rc-9front: use fetchFromShitHub
Date: Mon, 17 Jul 2023 03:57:03 +0000
Message-ID: <243902.patch.ff705b7d2e63@nixpkgs.nixlore.dev>
In-Reply-To: <243902@nixpkgs.nixlore.dev>
References: <243902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243902/commits/ff705b7d2e63a58f8583c792b82df96c33ef22ce
X-GitHub-Login: majiru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/rc-9front/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/shells/rc-9front/default.nix b/pkgs/shells/rc-9front/default.nix
index e68674dfb3d0..4240eff9622e 100644
--- a/pkgs/shells/rc-9front/default.nix
+++ b/pkgs/shells/rc-9front/default.nix
@@ -1,6 +1,7 @@
 { lib
 , stdenv
-, fetchgit
+, fetchFromShitHub
+, unstableGitUpdater
 , byacc
 , installShellFiles
 }:
@@ -9,8 +10,9 @@ stdenv.mkDerivation {
   pname = "rc-9front";
   version = "unstable-2022-11-01";
 
-  src = fetchgit {
-    url = "git://shithub.us/cinap_lenrek/rc";
+  src = fetchFromShitHub {
+    owner = "cinap_lenrek";
+    repo = "rc";
     rev = "69041639483e16392e3013491fcb382efd2b9374";
     hash = "sha256-xc+EfC4bc9ZA97jCQ6CGCzeLGf+Hx3/syl090/x4ew4=";
   };
@@ -32,6 +34,7 @@ stdenv.mkDerivation {
   '';
 
   passthru.shellPath = "/bin/rc";
+  passthru.updateScript = unstableGitUpdater { deepClone = true; };
 
   meta = with lib; {
     description = "The 9front shell";
