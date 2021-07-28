From: "Las Safin" <me@las.rs>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] chez-racket: Fix signing on Darwin (Thanks @Steven0351!)
Date: Wed, 28 Jul 2021 15:28:41 +0000
Message-ID: <131833.patch.177e4ff31fc5@nixpkgs.nixlore.dev>
In-Reply-To: <131833@nixpkgs.nixlore.dev>
References: <131833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131833/commits/177e4ff31fc51726eebb09b8a2b0b15c791c26a4
X-GitHub-Login: L-as
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/chez-racket/shared.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/chez-racket/shared.nix b/pkgs/development/compilers/chez-racket/shared.nix
index 06c1419fea6c..f5a9bbc1e5b4 100644
--- a/pkgs/development/compilers/chez-racket/shared.nix
+++ b/pkgs/development/compilers/chez-racket/shared.nix
@@ -23,7 +23,7 @@ stdenv.mkDerivation (args // {
     export LZ4="$(find ${lz4.out}/lib -type f | sort | head -n1)"
   '';
 
-  nativeBuildInputs = lib.optional stdenv.isDarwin darwin.cctools;
+  nativeBuildInputs = lib.optionals stdenv.isDarwin (with darwin; [ cctools autoSignDarwinBinariesHook ]);
   buildInputs = [ ncurses libX11 zlib lz4 ]
     ++ lib.optional stdenv.isDarwin libiconv;
 
