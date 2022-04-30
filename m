From: "Jason O'Conal" <jason.oconal@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tintin: remove due to lack of maintainers
Date: Sat, 30 Apr 2022 06:17:09 +0000
Message-ID: <170990.patch.58eae5a47e40@nixpkgs.nixlore.dev>
In-Reply-To: <170990@nixpkgs.nixlore.dev>
References: <170990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170990/commits/58eae5a47e4067acb18a7e52d1896141062d69b2
X-GitHub-Login: lovek323
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/tintin/default.nix   | 35 ---------------------------------
 pkgs/top-level/all-packages.nix |  2 +-
 2 files changed, 1 insertion(+), 36 deletions(-)
 delete mode 100644 pkgs/games/tintin/default.nix

diff --git a/pkgs/games/tintin/default.nix b/pkgs/games/tintin/default.nix
deleted file mode 100644
index aac7cf8f6ab4..000000000000
--- a/pkgs/games/tintin/default.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{ stdenv, fetchurl, lib, zlib, pcre
-, memorymappingHook, memstreamHook
-, tlsSupport ? true, gnutls ? null
-# ^ set { tlsSupport = false; } to reduce closure size by ~= 18.6 MB
-}:
-
-assert tlsSupport -> gnutls != null;
-
-stdenv.mkDerivation rec {
-  pname = "tintin";
-  version = "2.02.12";
-
-  src = fetchurl {
-    url    = "mirror://sourceforge/tintin/tintin-${version}.tar.gz";
-    sha256 = "sha256-tvn9TywefNyM/0Fy16gAFJYbA5Q4DO2RgiCdw014GgA=";
-  };
-
-  nativeBuildInputs = lib.optional tlsSupport gnutls.dev;
-  buildInputs = [ zlib pcre ]
-    ++ lib.optionals (stdenv.system == "x86_64-darwin") [ memorymappingHook memstreamHook ]
-    ++ lib.optional tlsSupport gnutls;
-
-  preConfigure = ''
-    cd src
-  '';
-
-  meta = with lib; {
-    description = "A free MUD client for macOS, Linux and Windows";
-    homepage    = "http://tintin.sourceforge.net";
-    license     = licenses.gpl2;
-    maintainers = with maintainers; [ lovek323 ];
-    mainProgram = "tt++";
-    platforms   = platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bd01fc2dd2d2..a6902d5a1cbf 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -32191,7 +32191,7 @@ with pkgs;
 
   tibia = pkgsi686Linux.callPackage ../games/tibia { };
 
-  tintin = callPackage ../games/tintin { };
+  tintin = throw "tintin has been removed due to lack of maintainers";
 
   tinyfugue = callPackage ../games/tinyfugue { };
 
