From: "Ken Matsui" <26405363+ken-matsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/tools/poac/default.nix
Date: Sun, 19 Jun 2022 16:09:25 +0000
Message-ID: <178258.patch.d0745d7b3b17@nixpkgs.nixlore.dev>
In-Reply-To: <178258@nixpkgs.nixlore.dev>
References: <178258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178258/commits/d0745d7b3b1752505cea4815932e53f401bffbf3
X-GitHub-Login: ken-matsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Anderson Torres <torres.anderson.85@protonmail.com>
---
 pkgs/development/tools/poac/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/poac/default.nix b/pkgs/development/tools/poac/default.nix
index 6db3acb56063..335b5cd17bef 100644
--- a/pkgs/development/tools/poac/default.nix
+++ b/pkgs/development/tools/poac/default.nix
@@ -90,9 +90,10 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ cmake git cacert ];
   buildInputs = [
-    (if stdenv.isDarwin
-      then boost179
-      else (boost179.override { enableShared = false; enableStatic = true; }))
+    (boost179.override {
+      enableShared = stdenv.isDarwin;
+      enableStatic = !stdenv.isDarwin;
+    })
     fmt_8
     git2Cpp
     glob
