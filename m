From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blink: use checkTarget
Date: Mon, 05 Jun 2023 11:53:14 +0000
Message-ID: <236077.patch.e86547dd4344@nixpkgs.nixlore.dev>
In-Reply-To: <236077@nixpkgs.nixlore.dev>
References: <236077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236077/commits/e86547dd43445bb31e56067543ccf6022980215a
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/blink/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/applications/emulators/blink/default.nix b/pkgs/applications/emulators/blink/default.nix
index 48e1a2a3a4ce..e522546078cf 100644
--- a/pkgs/applications/emulators/blink/default.nix
+++ b/pkgs/applications/emulators/blink/default.nix
@@ -13,9 +13,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   # 'make check' requires internet connection
   doCheck = true;
-  checkPhase = ''
-    make test
-  '';
+  checkTarget = "test";
 
   meta = {
     description = "Tiniest x86-64-linux emulator";
