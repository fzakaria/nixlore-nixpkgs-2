From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] eaglemode: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 22:36:25 +0000
Message-ID: <601561.patch.69baccc5a443@nixpkgs.nixlore.dev>
In-Reply-To: <601561@nixpkgs.nixlore.dev>
References: <601561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601561/commits/69baccc5a44382922f0a6431906f165139813658
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ea/eaglemode/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ea/eaglemode/package.nix b/pkgs/by-name/ea/eaglemode/package.nix
index 312ac01b2eb9..547979cc991a 100644
--- a/pkgs/by-name/ea/eaglemode/package.nix
+++ b/pkgs/by-name/ea/eaglemode/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  bashNonInteractive,
   perl,
   libx11,
   libxinerama,
@@ -50,12 +51,17 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail gtk+-2.0 gtk+-3.0
   '';
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
+    perl # Runs make.pl
     pkg-config
     makeWrapper
     copyDesktopItems
   ];
   buildInputs = [
+    bashNonInteractive # Shebangs of eaglemode.sh and emArch.sh
     perl
     libx11
     libxinerama
