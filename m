From: =?utf-8?q?Sebasti=C3=A1n_Mancilla?= <smancill@smancill.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dieharder: mark as unbroken on darwin
Date: Sun, 10 Jul 2022 03:08:51 +0000
Message-ID: <180913.patch.84f32ec938db@nixpkgs.nixlore.dev>
In-Reply-To: <180913@nixpkgs.nixlore.dev>
References: <180913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180913/commits/84f32ec938db1aa5427e366107116a0e21b16207
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Marked as broken by #173671 but builds and works fine on darwin, with
sandbox enabled.
---
 pkgs/tools/security/dieharder/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/tools/security/dieharder/default.nix b/pkgs/tools/security/dieharder/default.nix
index aa363a24a771..b85a5c39656e 100644
--- a/pkgs/tools/security/dieharder/default.nix
+++ b/pkgs/tools/security/dieharder/default.nix
@@ -27,7 +27,6 @@ stdenv.mkDerivation rec {
   };
 
   meta = with lib; {
-    broken = stdenv.isDarwin;
     description = "A Random Number Generator test suite";
     homepage = "https://webhome.phy.duke.edu/~rgb/General/dieharder.php";
     license = licenses.gpl2Plus;
