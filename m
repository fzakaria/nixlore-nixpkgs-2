From: "Rahul Butani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] kicad: gate `share` on Linux
Date: Tue, 02 May 2023 12:30:30 +0000
Message-ID: <229468.patch.f0f3b5e609be@nixpkgs.nixlore.dev>
In-Reply-To: <229468@nixpkgs.nixlore.dev>
References: <229468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229468/commits/f0f3b5e609be6a54fe22a0cfc035a8b64de8022a
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These folders don't appear to be present in the build output for macOS.
---
 pkgs/applications/science/electronics/kicad/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/science/electronics/kicad/default.nix b/pkgs/applications/science/electronics/kicad/default.nix
index 70584b6229d4..173568825298 100644
--- a/pkgs/applications/science/electronics/kicad/default.nix
+++ b/pkgs/applications/science/electronics/kicad/default.nix
@@ -207,7 +207,7 @@ stdenv.mkDerivation (finalAttrs: {
     )
   ;
 
-  postInstall = ''
+  postInstall = lib.optional stdenv.hostPlatform.isLinux ''
     mkdir -p $out/share
     ln -s ${finalAttrs.base}/share/applications $out/share/applications
     ln -s ${finalAttrs.base}/share/icons $out/share/icons
