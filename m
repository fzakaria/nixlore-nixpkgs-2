From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] netsurf-browser: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 21:21:27 +0000
Message-ID: <602046.patch.9d4050e56048@nixpkgs.nixlore.dev>
In-Reply-To: <602046@nixpkgs.nixlore.dev>
References: <602046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602046/commits/9d4050e5604877c8fd482caceb195186cbd534aa
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netsurf-browser/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ne/netsurf-browser/package.nix b/pkgs/by-name/ne/netsurf-browser/package.nix
index aad3218c546e..0c6daece8825 100644
--- a/pkgs/by-name/ne/netsurf-browser/package.nix
+++ b/pkgs/by-name/ne/netsurf-browser/package.nix
@@ -60,8 +60,12 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-wopiau/uQo0FOxP4i1xECSIkWXZSLRLq8TfP0y0gHLI=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     makeWrapper
+    nsgenbind
     perlPackages.HTMLParser
     perlPackages.perl
     pkg-config
@@ -100,7 +104,6 @@ stdenv.mkDerivation (finalAttrs: {
     libsvgtiny
     libutf8proc
     libwapcaplet
-    nsgenbind
   ]
   ++ lib.optionals (uilib == "framebuffer") [
     expat
