From: "hqurve" <hqurve@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cantor: fix linking libR.so
Date: Sat, 27 May 2023 18:49:55 +0000
Message-ID: <234479.patch.df5d3c351fc9@nixpkgs.nixlore.dev>
In-Reply-To: <234479@nixpkgs.nixlore.dev>
References: <234479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234479/commits/df5d3c351fc9f87d9b09bbb387811af1b567535a
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The libR.so is stored in ${R}/lib/R/lib instead of the usual ${R}/lib.
I suspect that this causes issues with the build system and prevents it from
linking libR.so correctly.

Fixes https://github.com/NixOS/nixpkgs/issues/234421
---
 pkgs/applications/kde/cantor.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/kde/cantor.nix b/pkgs/applications/kde/cantor.nix
index 0acfa430eaa7..5d076b19e512 100644
--- a/pkgs/applications/kde/cantor.nix
+++ b/pkgs/applications/kde/cantor.nix
@@ -87,7 +87,7 @@ mkDerivation {
   ++ lib.optional withQalculate libqalculate
   ++ lib.optional withLua luajit
   ++ lib.optional withPython python3
-  ++ lib.optional withR R
+  ++ lib.optional withR "${R}/lib/R" # Required for build system to automatically link ${R}/lib/R/lib/libR.so
   ++ lib.optional withSage sage-with-env
   ;
 
