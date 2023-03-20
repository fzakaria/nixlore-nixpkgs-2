From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] patchelfStable: revert "0.15.0 -> 0.17.2"
Date: Mon, 20 Mar 2023 15:02:09 +0000
Message-ID: <222207.patch.7a82250deac9@nixpkgs.nixlore.dev>
In-Reply-To: <222207@nixpkgs.nixlore.dev>
References: <222207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222207/commits/7a82250deac98a8253ab39f7f44dca02067a8381
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 9b3b562ff59257ad5deb8b4a7f4d399f0029ebdd.

`patchelf-0.17.2` caused regressions at least in `emacs` and `ldc`:
    https://github.com/NixOS/patchelf/issues/482

They are quite hard to diagnose without bisection. Let's revert back to
0.15.0.
---
 pkgs/development/tools/misc/patchelf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/misc/patchelf/default.nix b/pkgs/development/tools/misc/patchelf/default.nix
index ce50543cec8d..fc71c4aa4ea4 100644
--- a/pkgs/development/tools/misc/patchelf/default.nix
+++ b/pkgs/development/tools/misc/patchelf/default.nix
@@ -7,11 +7,11 @@
 
 stdenv.mkDerivation rec {
   pname = "patchelf";
-  version = "0.17.2";
+  version = "0.15.0";
 
   src = fetchurl {
     url = "https://github.com/NixOS/${pname}/releases/download/${version}/${pname}-${version}.tar.bz2";
-    sha256 = "sha256-uuLqN2By5CLBliGN2b3vBUjMwI2k3p82tGct+E6i2OI=";
+    sha256 = "sha256-9ANtPuTY4ijewb7/8PbkbYpA6eVw4AaOOdd+YuLIvcI=";
   };
 
   strictDeps = true;
