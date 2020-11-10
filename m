From: "Joe Hermaszewski" <git@monoid.al>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xorg.libX11: fix static build
Date: Tue, 10 Nov 2020 06:55:23 +0000
Message-ID: <103278.patch.2ac457ab3bbd@nixpkgs.nixlore.dev>
In-Reply-To: <103278@nixpkgs.nixlore.dev>
References: <103278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103278/commits/2ac457ab3bbd161dd779570f4e8d7c74a9525a70
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix the incorrect linking of the build tool `makekeys` during the build
process as described here https://github.com/NixOS/nixpkgs/issues/103195
---
 pkgs/top-level/static.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/top-level/static.nix b/pkgs/top-level/static.nix
index 865e5cf2900e..065018f4ba2f 100644
--- a/pkgs/top-level/static.nix
+++ b/pkgs/top-level/static.nix
@@ -287,9 +287,6 @@ in {
   libexecinfo = super.libexecinfo.override { enableShared = false; };
 
   xorg = super.xorg.overrideScope' (xorgself: xorgsuper: {
-    libX11 = xorgsuper.libX11.overrideAttrs (attrs: {
-      depsBuildBuild = attrs.depsBuildBuild ++ [ (self.buildPackages.stdenv.cc.libc.static or null) ];
-    });
     xauth = xorgsuper.xauth.overrideAttrs (attrs: {
       # missing transitive dependencies
       preConfigure = attrs.preConfigure or "" + ''
