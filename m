From: "Karol Chmist" <info+github@chmist.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Make devilutionx with BINARY_RELEASE flag on
Date: Mon, 08 Jun 2020 20:55:22 +0000
Message-ID: <89843.patch.1bd617877988@nixpkgs.nixlore.dev>
In-Reply-To: <89843@nixpkgs.nixlore.dev>
References: <89843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89843/commits/1bd6178779883b86f967f45ad009a4b94f4e9f9c
X-GitHub-Login: karolchmist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/devilutionx/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/games/devilutionx/default.nix b/pkgs/games/devilutionx/default.nix
index d0c4d752ec08..430e929129e8 100644
--- a/pkgs/games/devilutionx/default.nix
+++ b/pkgs/games/devilutionx/default.nix
@@ -19,7 +19,11 @@ in stdenv.mkDerivation rec {
     "-I${SDL2_ttf}/include/SDL2"
     ''-DTTF_FONT_PATH="${placeholder "out"}/share/fonts/truetype/CharisSILB.ttf"''
   ];
-
+  
+  cmakeFlags = [ 
+    "-DBINARY_RELEASE=ON" 
+  ];
+  
   nativeBuildInputs = [ pkg-config cmake ];
   buildInputs = [ libsodium SDL2' SDL2_mixer SDL2_ttf ];
 
