From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] shntool: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 20:02:56 +0000
Message-ID: <601511.patch.17e934eb86ad@nixpkgs.nixlore.dev>
In-Reply-To: <601511@nixpkgs.nixlore.dev>
References: <601511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601511/commits/17e934eb86ada1e7d35a2d3c4422ca15fd276df3
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shntool/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sh/shntool/package.nix b/pkgs/by-name/sh/shntool/package.nix
index 9fa975a20ad8..d1d77f0a1aad 100644
--- a/pkgs/by-name/sh/shntool/package.nix
+++ b/pkgs/by-name/sh/shntool/package.nix
@@ -26,9 +26,12 @@ stdenv.mkDerivation (finalAttrs: {
 
   prePatch = ''
     additional_patches=$(grep -v '#' ./debian/patches/series | while read patch; do echo "./debian/patches/$patch"; done | tr '\n' ' ')
-    patches="$patches $additional_patches"
+    appendToVar patches $additional_patches
   '';
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   buildInputs = [
     flac
   ];
