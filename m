From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] man-db: migrate to gdbm
Date: Wed, 05 Jul 2023 14:52:16 +0000
Message-ID: <241703.patch.8753f61080ca@nixpkgs.nixlore.dev>
In-Reply-To: <241703@nixpkgs.nixlore.dev>
References: <241703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241703/commits/8753f61080ca19332aa08ddab12443e6c5b48127
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/man-db/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/man-db/default.nix b/pkgs/tools/misc/man-db/default.nix
index 398984b8c534..ab660813bcae 100644
--- a/pkgs/tools/misc/man-db/default.nix
+++ b/pkgs/tools/misc/man-db/default.nix
@@ -1,5 +1,5 @@
 { buildPackages
-, db
+, gdbm
 , fetchurl
 , groff
 , gzip
@@ -28,7 +28,9 @@ stdenv.mkDerivation rec {
 
   strictDeps = true;
   nativeBuildInputs = [ autoreconfHook groff makeWrapper pkg-config zstd ];
-  buildInputs = [ libpipeline db groff ]; # (Yes, 'groff' is both native and build input)
+  buildInputs = [ libpipeline ]
+    ++ lib.optionals (!stdenv.isDarwin) [ gdbm ]
+    ++ [ groff ]; # (Yes, 'groff' is both native and build input)
   nativeCheckInputs = [ libiconv /* for 'iconv' binary */ ];
 
   patches = [ ./systemwide-man-db-conf.patch ];
