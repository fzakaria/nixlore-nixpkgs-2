From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libavif: disable thumbnailer if !build.canExecute host
Date: Wed, 23 Aug 2023 05:07:04 +0000
Message-ID: <250900.patch.08d7bd7a0113@nixpkgs.nixlore.dev>
In-Reply-To: <250900@nixpkgs.nixlore.dev>
References: <250900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250900/commits/08d7bd7a0113bf68387a821fa4ed5c15887fb685
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As suggested by @lopsided98 here:

  https://github.com/NixOS/nixpkgs/pull/250610#issuecomment-1687436383
---
 pkgs/development/libraries/libavif/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libavif/default.nix b/pkgs/development/libraries/libavif/default.nix
index eb8a8b1e3b542..d989e68000f6c 100644
--- a/pkgs/development/libraries/libavif/default.nix
+++ b/pkgs/development/libraries/libavif/default.nix
@@ -67,7 +67,7 @@ stdenv.mkDerivation rec {
     GDK_PIXBUF_MODULEDIR=${gdkPixbufModuleDir} \
     GDK_PIXBUF_MODULE_FILE=${gdkPixbufModuleFile} \
     gdk-pixbuf-query-loaders --update-cache
-
+  '' + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.buildPlatform) ''
     mkdir -p "$out/bin"
     makeWrapper ${gdk-pixbuf}/bin/gdk-pixbuf-thumbnailer "$out/libexec/gdk-pixbuf-thumbnailer-avif" \
       --set GDK_PIXBUF_MODULE_FILE ${gdkPixbufModuleFile}
