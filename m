From: "Kira Bruneau" <kira.bruneau@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ukmm: add updateScript
Date: Wed, 24 May 2023 17:41:38 +0000
Message-ID: <233857.patch.5a30c3df2344@nixpkgs.nixlore.dev>
In-Reply-To: <233857@nixpkgs.nixlore.dev>
References: <233857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233857/commits/5a30c3df2344ac5f9a0170be5360a97e45d2c516
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/games/ukmm/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/tools/games/ukmm/default.nix b/pkgs/tools/games/ukmm/default.nix
index 5e53f5003f5e..42cbed658ad0 100644
--- a/pkgs/tools/games/ukmm/default.nix
+++ b/pkgs/tools/games/ukmm/default.nix
@@ -7,6 +7,7 @@
 , atk
 , glib
 , gtk3-x11
+, nix-update-script
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -66,6 +67,8 @@ rustPlatform.buildRustPackage rec {
     "--skip=bnp::test_convert"
   ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = with lib; {
     description = "A new mod manager for The Legend of Zelda: Breath of the Wild";
     homepage = "https://github.com/NiceneNerd/ukmm";
