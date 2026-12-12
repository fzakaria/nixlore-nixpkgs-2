From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] gwt240: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 20:24:22 +0000
Message-ID: <601527.patch.13217be31108@nixpkgs.nixlore.dev>
In-Reply-To: <601527@nixpkgs.nixlore.dev>
References: <601527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601527/commits/13217be311085394139688ea7f2b584745d1f6c7
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gw/gwt240/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/gw/gwt240/package.nix b/pkgs/by-name/gw/gwt240/package.nix
index 03ef01b78f0f..5b259e5d6b07 100644
--- a/pkgs/by-name/gw/gwt240/package.nix
+++ b/pkgs/by-name/gw/gwt240/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   unzip,
+  bashNonInteractive,
 }:
 
 stdenv.mkDerivation rec {
@@ -14,8 +15,14 @@ stdenv.mkDerivation rec {
     sha256 = "1gvyg00vx7fdqgfl2w7nhql78clg3abs6fxxy7m03pprdm5qmm17";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ unzip ];
 
+  # Shebangs of benchmarkViewer, i18nCreator and webAppCreator
+  buildInputs = [ bashNonInteractive ];
+
   installPhase = ''
     mkdir -p $out
     unzip $src
