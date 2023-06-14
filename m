From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/23] ukmm: fix build
Date: Wed, 14 Jun 2023 23:33:46 +0000
Message-ID: <237849.patch.e2fa8b7f9b98@nixpkgs.nixlore.dev>
In-Reply-To: <237849@nixpkgs.nixlore.dev>
References: <237849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237849/commits/e2fa8b7f9b987f50b8e9aab7bc43a690f137dc61
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/games/ukmm/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/games/ukmm/default.nix b/pkgs/tools/games/ukmm/default.nix
index f47b0decc733..05b5d1909939 100644
--- a/pkgs/tools/games/ukmm/default.nix
+++ b/pkgs/tools/games/ukmm/default.nix
@@ -7,6 +7,7 @@
 , atk
 , glib
 , gtk3-x11
+, pkgsStatic
 , nix-update-script
 }:
 
@@ -47,6 +48,7 @@ rustPlatform.buildRustPackage rec {
     atk
     glib
     gtk3-x11
+    pkgsStatic.zstd
   ];
 
   cargoTestFlags = [
