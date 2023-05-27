From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] lowdown: delete liblowdown.so symlink on darwin
Date: Sat, 27 May 2023 09:10:47 +0000
Message-ID: <234389.patch.909364c436cb@nixpkgs.nixlore.dev>
In-Reply-To: <234389@nixpkgs.nixlore.dev>
References: <234389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234389/commits/909364c436cbfe6262980ae204e1a5ad4d650bc8
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/typesetting/lowdown/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/typesetting/lowdown/default.nix b/pkgs/tools/typesetting/lowdown/default.nix
index bc60f8a33cab..9577fa2e5c04 100644
--- a/pkgs/tools/typesetting/lowdown/default.nix
+++ b/pkgs/tools/typesetting/lowdown/default.nix
@@ -58,6 +58,7 @@ stdenv.mkDerivation rec {
       # Make sure we are re-creating a symbolic link here
       test -L "$lib/lib/liblowdown.so"
       ln -s "$darwinDylib" "$lib/lib/liblowdown.dylib"
+      rm "$lib/lib/liblowdown.so"
     '';
 
   doInstallCheck = true;
