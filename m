From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fixup! libopus: fix build
Date: Sun, 11 Jun 2023 11:27:06 +0000
Message-ID: <237177.patch.f771da3983bd@nixpkgs.nixlore.dev>
In-Reply-To: <237177@nixpkgs.nixlore.dev>
References: <237177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237177/commits/f771da3983bded2a7ad802749773d0d953307ba7
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libopus/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libopus/default.nix b/pkgs/development/libraries/libopus/default.nix
index 8b7d1261f552..098b0b6ea848 100644
--- a/pkgs/development/libraries/libopus/default.nix
+++ b/pkgs/development/libraries/libopus/default.nix
@@ -32,7 +32,7 @@ stdenv.mkDerivation rec {
   mesonFlags = [
     (lib.mesonBool "fixed-point" fixedPoint)
     (lib.mesonBool "custom-modes" withCustomModes)
-    (lib.mesonEnable "asm" stdenv.hostPlatform.isAarch)
+    (lib.mesonEnable "asm" false)
     (lib.mesonEnable "docs" false)
   ];
 
