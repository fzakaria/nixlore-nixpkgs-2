From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] squafsTools: fix cross
Date: Tue, 26 Apr 2022 14:57:05 +0000
Message-ID: <170433.patch.4f653a68d8b6@nixpkgs.nixlore.dev>
In-Reply-To: <170433@nixpkgs.nixlore.dev>
References: <170433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170433/commits/4f653a68d8b676931fabeab4b8eec2dcb9c1e5af
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/squashfs/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/filesystems/squashfs/default.nix b/pkgs/tools/filesystems/squashfs/default.nix
index 0b2d6ae9cd65..3be3865ccd07 100644
--- a/pkgs/tools/filesystems/squashfs/default.nix
+++ b/pkgs/tools/filesystems/squashfs/default.nix
@@ -35,7 +35,9 @@ stdenv.mkDerivation rec {
   ] ++ lib.optional stdenv.isDarwin ./darwin.patch;
 
   strictDeps = true;
-  nativeBuildInputs = [ help2man which ];
+  nativeBuildInputs = [ which ]
+    # when cross-compiling help2man cannot run the cross-compiled binary
+    ++ lib.optionals (stdenv.hostPlatform == stdenv.buildPlatform) [ help2man ];
   buildInputs = [ zlib xz zstd lz4 lzo ];
 
   preBuild = ''
