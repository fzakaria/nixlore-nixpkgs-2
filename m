From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clightning: use system libsodium
Date: Mon, 25 Jan 2021 18:24:26 +0000
Message-ID: <110807.patch.b002d7455d1a@nixpkgs.nixlore.dev>
In-Reply-To: <110807@nixpkgs.nixlore.dev>
References: <110807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110807/commits/b002d7455d1a543b09a6c5305b53af9e6f30d926
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/blockchains/clightning.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/blockchains/clightning.nix b/pkgs/applications/blockchains/clightning.nix
index fa4d8b8d4da4..745ac349975c 100644
--- a/pkgs/applications/blockchains/clightning.nix
+++ b/pkgs/applications/blockchains/clightning.nix
@@ -10,6 +10,7 @@
 , unzip
 , which
 , gmp
+, libsodium
 , python3
 , sqlite
 , zlib
@@ -28,7 +29,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ autogen autoconf automake gettext libtool pkg-config py3 unzip which ];
 
-  buildInputs = [ gmp sqlite zlib ];
+  buildInputs = [ gmp libsodium sqlite zlib ];
 
   postPatch = ''
     patchShebangs \
