From: =?utf-8?q?Dani=C3=ABl_de_Kok?= <me@danieldk.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sentencepiece: move gperftools to buildInputs
Date: Mon, 05 Oct 2020 18:54:23 +0000
Message-ID: <99645.patch.28adb93aae77@nixpkgs.nixlore.dev>
In-Reply-To: <99645@nixpkgs.nixlore.dev>
References: <99645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99645/commits/28adb93aae771fc719c95ce95411276935b27a3b
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/sentencepiece/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/sentencepiece/default.nix b/pkgs/development/libraries/sentencepiece/default.nix
index 7a630fded850..7120848921fe 100644
--- a/pkgs/development/libraries/sentencepiece/default.nix
+++ b/pkgs/development/libraries/sentencepiece/default.nix
@@ -18,7 +18,9 @@ stdenv.mkDerivation rec {
     sha256 = "1yg55h240iigjaii0k70mjb4sh3mgg54rp2sz8bx5glnsjwys5s3";
   };
 
-  nativeBuildInputs = [ cmake ] ++ stdenv.lib.optional withGPerfTools gperftools;
+  nativeBuildInputs = [ cmake ];
+
+  buildInputs = stdenv.lib.optional withGPerfTools gperftools;
 
   cmakeFlags = [
     "-DSPM_ENABLE_SHARED=${if enableStatic then "OFF" else "ON"}"
