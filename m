From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] rhino: allow local networking on darwin
Date: Sun, 13 Dec 2026 20:27:11 +0000
Message-ID: <602002.patch.894c9f66d0f0@nixpkgs.nixlore.dev>
In-Reply-To: <602002@nixpkgs.nixlore.dev>
References: <602002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602002/commits/894c9f66d0f08e112058649e52f053fdf7b72507
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rh/rhino/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/rh/rhino/package.nix b/pkgs/by-name/rh/rhino/package.nix
index d28164c8937e..fdb13a877938 100644
--- a/pkgs/by-name/rh/rhino/package.nix
+++ b/pkgs/by-name/rh/rhino/package.nix
@@ -29,6 +29,8 @@ stdenv.mkDerivation (finalAttrs: {
     ln -s "js-$pkgver.jar" "$out/share/java/js.jar"
   '';
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     description = "Implementation of JavaScript written in Java";
 
