From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] fig2dev: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 20:15:06 +0000
Message-ID: <601520.patch.ebce886ae196@nixpkgs.nixlore.dev>
In-Reply-To: <601520@nixpkgs.nixlore.dev>
References: <601520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601520/commits/ebce886ae196731305fd58487cfcb452258610ec
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/fig2dev/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fi/fig2dev/package.nix b/pkgs/by-name/fi/fig2dev/package.nix
index a42db77a1cda..b610c27be7c3 100644
--- a/pkgs/by-name/fi/fig2dev/package.nix
+++ b/pkgs/by-name/fi/fig2dev/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  bashNonInteractive,
   fetchpatch,
   fetchurl,
   ghostscript,
@@ -35,8 +36,14 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ makeWrapper ];
-  buildInputs = [ libpng ];
+  buildInputs = [
+    bashNonInteractive # Shebangs of fig2ps2tex and pic2tpic
+    libpng
+  ];
 
   env.GSEXE = "${ghostscript}/bin/gs";
 
