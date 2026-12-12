From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] xfig: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 20:15:08 +0000
Message-ID: <601520.patch.a72e68afadca@nixpkgs.nixlore.dev>
In-Reply-To: <601520@nixpkgs.nixlore.dev>
References: <601520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601520/commits/a72e68afadca267eeeaa09ba9644be8d64a5d728
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xf/xfig/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/xf/xfig/package.nix b/pkgs/by-name/xf/xfig/package.nix
index 0ebf048d691d..8ee131ca5e4d 100644
--- a/pkgs/by-name/xf/xfig/package.nix
+++ b/pkgs/by-name/xf/xfig/package.nix
@@ -5,6 +5,7 @@
   fetchpatch,
   makeWrapper,
   imagemagick,
+  libjpeg,
   libxpm,
   libxmu,
   libxi,
@@ -24,12 +25,16 @@ stdenv.mkDerivation rec {
     hash = "sha256-vFcqGIHl4gmHrFkBWLBBq3gDhFqWkQNtO6XpgvZtnKM=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     imagemagick
     makeWrapper
   ];
 
   buildInputs = [
+    libjpeg
     libxpm
     libxmu
     libxi
