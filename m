From: "Bernardo Meurer" <bernardo@meurer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] waybar: explicitly enable layer-shell and manpages
Date: Tue, 17 Aug 2021 10:04:35 +0000
Message-ID: <134418.patch.a71946413efb@nixpkgs.nixlore.dev>
In-Reply-To: <134418@nixpkgs.nixlore.dev>
References: <134418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134418/commits/a71946413efbaf63520621057a001fd1c6b29a62
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/waybar/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/misc/waybar/default.nix b/pkgs/applications/misc/waybar/default.nix
index 59639c1613c0..c74b79b3cb64 100644
--- a/pkgs/applications/misc/waybar/default.nix
+++ b/pkgs/applications/misc/waybar/default.nix
@@ -72,6 +72,8 @@ stdenv.mkDerivation rec {
     }
   ) ++ [
     "-Dsystemd=disabled"
+    "-Dgtk-layer-shell=enabled"
+    "-Dman-pages=enabled"
   ];
 
   preFixup = lib.optional withMediaPlayer ''
