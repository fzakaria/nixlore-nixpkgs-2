From: "Alex Griffin" <a@ajgrf.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] darkman: Don't use DESTDIR
Date: Mon, 11 Jul 2022 21:33:20 +0000
Message-ID: <181164.patch.f67553a26fda@nixpkgs.nixlore.dev>
In-Reply-To: <181164@nixpkgs.nixlore.dev>
References: <181164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181164/commits/f67553a26fda4ae49a0667f6de8227f5f4402418
X-GitHub-Login: axgfn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/darkman/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/darkman/default.nix b/pkgs/applications/misc/darkman/default.nix
index 2ad33838bec5..d529b4597acb 100644
--- a/pkgs/applications/misc/darkman/default.nix
+++ b/pkgs/applications/misc/darkman/default.nix
@@ -31,7 +31,7 @@ buildGoModule rec {
 
   installPhase = ''
     runHook preInstall
-    make DESTDIR=$out PREFIX=/ install
+    make PREFIX=$out install
     runHook postInstall
   '';
 
