From: "Daniel Nagy" <danielnagy@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] libzip: add openssl optional dependency
Date: Sun, 04 Apr 2021 14:18:30 +0000
Message-ID: <118464.patch.f8df64c887b4@nixpkgs.nixlore.dev>
In-Reply-To: <118464@nixpkgs.nixlore.dev>
References: <118464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118464/commits/f8df64c887b47bb92b5045c80b31841b738e6177
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libzip/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libzip/default.nix b/pkgs/development/libraries/libzip/default.nix
index 493079a4373e..8e21fac977e4 100644
--- a/pkgs/development/libraries/libzip/default.nix
+++ b/pkgs/development/libraries/libzip/default.nix
@@ -9,6 +9,8 @@
 , bzip2
 , withLZMA ? false
 , xz
+, withOpenssl ? false
+, openssl
 }:
 
 stdenv.mkDerivation rec {
@@ -32,7 +34,9 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ cmake perl groff ];
   propagatedBuildInputs = [ zlib ];
-  buildInputs = (lib.optional withLZMA xz) ++ (lib.optional withBzip2 bzip2);
+  buildInputs = (lib.optional withLZMA xz)
+    ++ (lib.optional withBzip2 bzip2)
+    ++ (lib.optional withOpenssl openssl );
 
   preCheck = ''
     # regress/runtest is a generated file
