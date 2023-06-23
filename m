From: "Philip Wilk" <wiryfuture@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lapce: disable updater
Date: Fri, 23 Jun 2023 01:35:54 +0000
Message-ID: <239274.patch.2e4f8554d2ae@nixpkgs.nixlore.dev>
In-Reply-To: <239274@nixpkgs.nixlore.dev>
References: <239274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239274/commits/2e4f8554d2ae1d2785e369ade41bbea5cc4fced8
X-GitHub-Login: jadewilk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/lapce/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/editors/lapce/default.nix b/pkgs/applications/editors/lapce/default.nix
index 01ae7308ee06..d06647579b9a 100644
--- a/pkgs/applications/editors/lapce/default.nix
+++ b/pkgs/applications/editors/lapce/default.nix
@@ -84,6 +84,10 @@ rustPlatform.buildRustPackage rec {
     };
   };
 
+  postPatch = ''
+    substituteInPlace lapce-ui/Cargo.toml --replace ", \"lapce-data/updater\"" ""
+  '';
+
   nativeBuildInputs = [
     cmake
     pkg-config
