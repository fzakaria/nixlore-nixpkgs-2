From: "Olli Helenius" <liff@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wordgrinder: fix build
Date: Thu, 17 Sep 2020 17:47:07 +0000
Message-ID: <98170.patch.182c9afd70aa@nixpkgs.nixlore.dev>
In-Reply-To: <98170@nixpkgs.nixlore.dev>
References: <98170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98170/commits/182c9afd70aa3992fc2b673dc4eadc4a20620287
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8cb1e75e3b6766322067bd6d6e933eb66c702f9f)
---
 pkgs/applications/office/wordgrinder/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/office/wordgrinder/default.nix b/pkgs/applications/office/wordgrinder/default.nix
index c2ccbabe2f16..6438bed48285 100644
--- a/pkgs/applications/office/wordgrinder/default.nix
+++ b/pkgs/applications/office/wordgrinder/default.nix
@@ -16,6 +16,7 @@ stdenv.mkDerivation rec {
     "PREFIX=$(out)"
     "LUA_INCLUDE=${lua52Packages.lua}/include"
     "LUA_LIB=${lua52Packages.lua}/lib/liblua.so"
+    "OBJDIR=$TMP/wg-build"
   ];
 
   preBuild = stdenv.lib.optionalString stdenv.isLinux ''
