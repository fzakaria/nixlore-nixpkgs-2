From: "Daniel Nagy" <danielnagy@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] libzip: build man pages
Date: Sun, 04 Apr 2021 14:18:27 +0000
Message-ID: <118464.patch.9b8aca3940e3@nixpkgs.nixlore.dev>
In-Reply-To: <118464@nixpkgs.nixlore.dev>
References: <118464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118464/commits/9b8aca3940e339b0a83ce9f4b597ea3cdb9b200e
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libzip/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libzip/default.nix b/pkgs/development/libraries/libzip/default.nix
index ddefa16c2c1d..8de14398bbe3 100644
--- a/pkgs/development/libraries/libzip/default.nix
+++ b/pkgs/development/libraries/libzip/default.nix
@@ -4,6 +4,7 @@
 , fetchurl
 , perl
 , zlib
+, groff
 }:
 
 stdenv.mkDerivation rec {
@@ -23,9 +24,9 @@ stdenv.mkDerivation rec {
     })
   ];
 
-  outputs = [ "out" "dev" ];
+  outputs = [ "out" "dev" "man" ];
 
-  nativeBuildInputs = [ cmake perl ];
+  nativeBuildInputs = [ cmake perl groff ];
   propagatedBuildInputs = [ zlib ];
 
   preCheck = ''
