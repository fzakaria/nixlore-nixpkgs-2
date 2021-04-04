From: "Daniel Nagy" <danielnagy@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] libzip: add withBzip2 and withLZMA arguments
Date: Sun, 04 Apr 2021 14:18:28 +0000
Message-ID: <118464.patch.b18dd7464ff9@nixpkgs.nixlore.dev>
In-Reply-To: <118464@nixpkgs.nixlore.dev>
References: <118464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118464/commits/b18dd7464ff9388bf1d080c114b38c1aa9e0fd60
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libzip/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/libraries/libzip/default.nix b/pkgs/development/libraries/libzip/default.nix
index 8de14398bbe3..22adda7f9be6 100644
--- a/pkgs/development/libraries/libzip/default.nix
+++ b/pkgs/development/libraries/libzip/default.nix
@@ -5,6 +5,10 @@
 , perl
 , zlib
 , groff
+, withBzip2 ? false
+, bzip2
+, withLZMA ? false
+, xz
 }:
 
 stdenv.mkDerivation rec {
@@ -28,6 +32,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ cmake perl groff ];
   propagatedBuildInputs = [ zlib ];
+  buildInputs = (lib.optional withLZMA xz) ++ (lib.optional withBzip2 bzip2);
 
   preCheck = ''
     # regress/runtest is a generated file
