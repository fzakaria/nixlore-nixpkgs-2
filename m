From: =?utf-8?q?Eduardo_S=C3=A1nchez_Mu=C3=B1oz?= <esm@eduardosm.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] amule: unbreak
Date: Sat, 10 Apr 2021 14:51:21 +0000
Message-ID: <119043.patch.acf4e2c84a6c@nixpkgs.nixlore.dev>
In-Reply-To: <119043@nixpkgs.nixlore.dev>
References: <119043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119043/commits/acf4e2c84a6cc57ebf2712cfecb06718df1d5100
X-GitHub-Login: eduardosm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/p2p/amule/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/networking/p2p/amule/default.nix b/pkgs/tools/networking/p2p/amule/default.nix
index 075d60038d8e..49f20bf525ff 100644
--- a/pkgs/tools/networking/p2p/amule/default.nix
+++ b/pkgs/tools/networking/p2p/amule/default.nix
@@ -35,14 +35,14 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ autoreconfHook gettext makeWrapper pkg-config ];
 
   buildInputs = [
-    zlib wxGTK perl cryptopp libupnp
+    zlib wxGTK perl cryptopp.dev libupnp
   ] ++ lib.optional httpServer libpng
     ++ lib.optional client libX11;
 
   enableParallelBuilding = true;
 
   configureFlags = [
-    "--with-crypto-prefix=${cryptopp}"
+    "--with-crypto-prefix=${cryptopp.dev}"
     "--disable-debug"
     "--enable-optimize"
     (lib.enableFeature monolithic   "monolithic")
@@ -75,7 +75,5 @@ stdenv.mkDerivation rec {
     license = licenses.gpl2Plus;
     maintainers = with maintainers; [ phreedom ];
     platforms = platforms.unix;
-    # Could not find crypto++ installation or sources.
-    broken = true;
   };
 }
