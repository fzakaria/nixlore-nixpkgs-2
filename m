From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ncmpcpp: fix cross compile
Date: Wed, 07 Sep 2022 19:36:26 +0000
Message-ID: <190175.patch.a436fdb3f039@nixpkgs.nixlore.dev>
In-Reply-To: <190175@nixpkgs.nixlore.dev>
References: <190175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190175/commits/a436fdb3f039d8955131ba835f8e5e224d6c1ba4
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/ncmpcpp/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/ncmpcpp/default.nix b/pkgs/applications/audio/ncmpcpp/default.nix
index ed21f047d87b..e97bb2c130e5 100644
--- a/pkgs/applications/audio/ncmpcpp/default.nix
+++ b/pkgs/applications/audio/ncmpcpp/default.nix
@@ -25,13 +25,17 @@ stdenv.mkDerivation rec {
   };
 
   enableParallelBuilding = true;
+
+  strictDeps = true;
+
   configureFlags = [ "BOOST_LIB_SUFFIX=" ]
     ++ lib.optional outputsSupport "--enable-outputs"
     ++ lib.optional visualizerSupport "--enable-visualizer --with-fftw"
     ++ lib.optional clockSupport "--enable-clock"
     ++ lib.optional taglibSupport "--with-taglib";
 
-  nativeBuildInputs = [ pkg-config ];
+  nativeBuildInputs = [ pkg-config ]
+    ++ lib.optional taglibSupport taglib;
 
   buildInputs = [ boost libmpdclient ncurses readline libiconv icu curl ]
     ++ lib.optional visualizerSupport fftw
