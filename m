From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] s-tar: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 23:00:46 +0000
Message-ID: <601578.patch.1ff22f4143e1@nixpkgs.nixlore.dev>
In-Reply-To: <601578@nixpkgs.nixlore.dev>
References: <601578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601578/commits/1ff22f4143e1f0e3738d126b3c3b96f6fb6668f9
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/s-/s-tar/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/s-/s-tar/package.nix b/pkgs/by-name/s-/s-tar/package.nix
index e48fb7b1cdeb..ba4cc677e693 100644
--- a/pkgs/by-name/s-/s-tar/package.nix
+++ b/pkgs/by-name/s-/s-tar/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  bashNonInteractive,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -12,6 +13,12 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "0xpp8gf0ghwdgncdwx17fpadxislwrj48gcm42851hz6p8p6c60v";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  # Shebangs of share/doc/star/testscripts/mk and mk2
+  buildInputs = [ bashNonInteractive ];
+
   preConfigure = "rm configure";
   preBuild = "sed 's_/bin/__g' -i RULES/*";
   makeFlags = [ "GMAKE_NOWARN=true" ];
