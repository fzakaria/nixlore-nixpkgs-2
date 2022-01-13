From: =?utf-8?q?Jos=C3=A9_Romildo?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] mojave-gtk-theme: replace duplicate files with hardlinks
Date: Thu, 13 Jan 2022 13:59:41 +0000
Message-ID: <154888.patch.1a808ce3844f@nixpkgs.nixlore.dev>
In-Reply-To: <154888@nixpkgs.nixlore.dev>
References: <154888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154888/commits/1a808ce3844fe5782b62c767ac443a49b9e2dc3c
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/themes/mojave/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/data/themes/mojave/default.nix b/pkgs/data/themes/mojave/default.nix
index 05cbc411008c..c1ed0721a48a 100644
--- a/pkgs/data/themes/mojave/default.nix
+++ b/pkgs/data/themes/mojave/default.nix
@@ -76,9 +76,15 @@ stdenv.mkDerivation rec {
 
   installPhase = ''
     runHook preInstall
+
     name= ./install.sh --theme all --dest $out/share/themes
+
     install -D -t $out/share/wallpapers ../"macOS Mojave Wallpapers"/*
-    jdupes -l -r $out/share
+
+    # Replace duplicate files with hardlinks to the first file in each
+    # set of duplicates, reducing the installed size in about 53%
+    jdupes -L -r $out/share
+
     runHook postInstall
   '';
 
