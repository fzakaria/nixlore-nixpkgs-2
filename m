From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gst-plugins-base: mark as broken
Date: Mon, 06 Jul 2020 09:33:53 +0000
Message-ID: <92261.c654125502@nixpkgs.nixlore.dev>
In-Reply-To: <92261@nixpkgs.nixlore.dev>
References: <92261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92261#issuecomment-654125502
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, the build turned out to be rather easy to fix
```diff
--- a/pkgs/development/libraries/gstreamer/legacy/gst-plugins-base/default.nix
+++ b/pkgs/development/libraries/gstreamer/legacy/gst-plugins-base/default.nix
@@ -2,3 +2,3 @@
 , libogg, libtheora, libvorbis, freetype, pango, liboil, glib, cairo, orc
-, libintl
+, libintl, gnumake42
 , ApplicationServices
@@ -37,2 +37,3 @@ stdenv.mkDerivation rec {
   # TODO : v4l, libvisual
+  nativeBuildInputs = [ gnumake42 ];
   buildInputs =
```
but I expect we still want to keep it disabled by default (in some way)?
