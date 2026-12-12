From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] unscii: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 22:30:29 +0000
Message-ID: <601557.patch.d8802f84ca6e@nixpkgs.nixlore.dev>
In-Reply-To: <601557@nixpkgs.nixlore.dev>
References: <601557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601557/commits/d8802f84ca6e3fc0bfced7b82cd0a7aaab6f4142
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unscii/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/un/unscii/package.nix b/pkgs/by-name/un/unscii/package.nix
index fada10e28a64..8b3564ed4468 100644
--- a/pkgs/by-name/un/unscii/package.nix
+++ b/pkgs/by-name/un/unscii/package.nix
@@ -26,13 +26,21 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "0msvqrq7x36p76a2n5bzkadh95z954ayqa08wxd017g4jpa1a4jd";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     perlenv
     bdftopcf
     fontforge
+    SDL # sdl-config
+    mkfontscale
+  ];
+
+  # Libraries of bm2uns, which the build compiles with the host compiler
+  buildInputs = [
     SDL
     SDL_image
-    mkfontscale
   ];
 
   # Fixes shebang -> wrapper problem on Darwin
