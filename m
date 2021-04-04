From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Update pkgs/development/libraries/libzip/default.nix
Date: Sun, 04 Apr 2021 14:18:31 +0000
Message-ID: <118464.patch.e1fcfa01bcd5@nixpkgs.nixlore.dev>
In-Reply-To: <118464@nixpkgs.nixlore.dev>
References: <118464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118464/commits/e1fcfa01bcd5f7780da823175f832e953c7befc2
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libzip/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/libzip/default.nix b/pkgs/development/libraries/libzip/default.nix
index 8e21fac977e4..a3f7f3ef5f6f 100644
--- a/pkgs/development/libraries/libzip/default.nix
+++ b/pkgs/development/libraries/libzip/default.nix
@@ -34,9 +34,9 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ cmake perl groff ];
   propagatedBuildInputs = [ zlib ];
-  buildInputs = (lib.optional withLZMA xz)
-    ++ (lib.optional withBzip2 bzip2)
-    ++ (lib.optional withOpenssl openssl );
+  buildInputs = lib.optionals withLZMA [ xz ]
+    ++ lib.optionals withBzip2 [ bzip2 ]
+    ++ lib.optionals withOpenssl [ openssl ];
 
   preCheck = ''
     # regress/runtest is a generated file
