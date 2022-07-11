From: "Alex Griffin" <a@ajgrf.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] darkman: Add missing runHooks
Date: Mon, 11 Jul 2022 21:33:18 +0000
Message-ID: <181164.patch.6054a0b9c918@nixpkgs.nixlore.dev>
In-Reply-To: <181164@nixpkgs.nixlore.dev>
References: <181164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181164/commits/6054a0b9c91822a86fbfd5568e85379608c8b1d6
X-GitHub-Login: axgfn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/darkman/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/misc/darkman/default.nix b/pkgs/applications/misc/darkman/default.nix
index 67e7b65925d3..7020899eb452 100644
--- a/pkgs/applications/misc/darkman/default.nix
+++ b/pkgs/applications/misc/darkman/default.nix
@@ -24,11 +24,15 @@ buildGoModule rec {
   '';
 
   buildPhase = ''
+    runHook preBuild
     make build
+    runHook postBuild
   '';
 
   installPhase = ''
+    runHook preInstall
     make DESTDIR=$out PREFIX=/ install
+    runHook postInstall
   '';
 
   meta = with lib; {
