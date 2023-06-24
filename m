From: "alex" <alexmat2on@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grafx2: rename output binary
Date: Sat, 24 Jun 2023 16:32:52 +0000
Message-ID: <239612.patch.adcc9adfec23@nixpkgs.nixlore.dev>
In-Reply-To: <239612@nixpkgs.nixlore.dev>
References: <239612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239612/commits/adcc9adfec237a0e0823bdab23f3fa07779d91c4
X-GitHub-Login: alexmat2on
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/grafx2/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/graphics/grafx2/default.nix b/pkgs/applications/graphics/grafx2/default.nix
index 26454897ddab..aa86516d9408 100644
--- a/pkgs/applications/graphics/grafx2/default.nix
+++ b/pkgs/applications/graphics/grafx2/default.nix
@@ -37,12 +37,16 @@ stdenv.mkDerivation rec {
   makeFlags = [ "-C src" ];
   installFlags = [ "-C src" "PREFIX=$(out)" ];
 
+  postInstall = ''
+    mv $out/bin/grafx2-sdl $out/bin/grafx2
+  '';
+
   meta = {
     description = "Bitmap paint program inspired by the Amiga programs Deluxe Paint and Brilliance";
     homepage = "http://pulkomandy.tk/projects/GrafX2";
     license = lib.licenses.gpl2;
     platforms = [ "x86_64-linux" "i686-linux" ];
     maintainers = [];
-    mainProgram = "grafx2-sdl";
+    mainProgram = "grafx2";
   };
 }
