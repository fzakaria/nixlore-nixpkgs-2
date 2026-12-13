From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ogre-next: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 10:15:03 +0000
Message-ID: <601775.patch.dc5e105061a2@nixpkgs.nixlore.dev>
In-Reply-To: <601775@nixpkgs.nixlore.dev>
References: <601775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601775/commits/dc5e105061a2995a6f549aa52f04abb1b1482199
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/og/ogre-next/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/og/ogre-next/package.nix b/pkgs/by-name/og/ogre-next/package.nix
index 5ac79b829de8..ed9f33e6ddf5 100644
--- a/pkgs/by-name/og/ogre-next/package.nix
+++ b/pkgs/by-name/og/ogre-next/package.nix
@@ -72,6 +72,9 @@ stdenv.mkDerivation (finalAttrs: {
         'string(REGEX REPLACE "(\r?\n)+$" "" CMAKE_OSX_SYSROOT "''${CMAKE_OSX_SYSROOT}")' ""
   '';
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     cmake
     pkg-config
