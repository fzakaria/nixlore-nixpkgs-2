From: "YoshiRulz" <YoshiRulz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ImageMagick: Enable Pango when enabling librsvg
Date: Mon, 26 Sep 2022 17:39:07 +0000
Message-ID: <192344.c1258389840@nixpkgs.nixlore.dev>
In-Reply-To: <192344@nixpkgs.nixlore.dev>
References: <192344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192344#issuecomment-1258389840
X-GitHub-Login: YoshiRulz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`repro.sh`:
```sh
#!/bin/sh
echo '====='
magick --version
echo '===== simple text'
magick -background '#212121' -fill white -font DejaVu-Sans -size 200x50 -gravity center label:'Hello, world!' simple_text.png
magick identify simple_text.png
echo '===== Pango text'
ls -l script.pango.txt
magick -background '#212121' -size 150x80 -gravity center pango:@script.pango.txt pango_text.png
magick identify pango_text.png
echo '====='
```
`script.pango.txt`:
```xml
<markup><span fgcolor="white" font_family="DejaVu Sans">multi-line with
<span font_size="150%">LARGE</span>
text in middle</span></markup>
```
`default.nix`:
```nix
{ pkgs ? import (fetchTarball "https://github.com/NixOS/nixpkgs/archive/nixos-unstable.tar.gz") {} }:
pkgs.stdenv.mkDerivation {
	pname = "repro";
	version = "0.1.0";
	src = builtins.path { path = ./.; name = "source"; };
	nativeBuildInputs = [
		(pkgs.imagemagick.overrideAttrs (oldAttrs: {
			# sufficient to fix Pango text
#			buildInputs = oldAttrs.buildInputs ++ [ pkgs.pango ];
#			configureFlags = oldAttrs.configureFlags ++ [ "--with-pango" ];
			# these were reported to fix the fontconfig error messages for other packages, but don't seem to work for IM
#			FONTCONFIG_FILE = pkgs.makeFontsConf { fontDirectories = [ pkgs.freefont_ttf ]; }; # Fontconfig error: Cannot load default config file
#			preBuild = ''export XDG_CACHE_HOME="$(mktemp -d)"''; # Resolves the warning "Fontconfig error: No writable cache directories"
		}))
	];
	dontPatch = true;
	dontConfigure = true;
	buildPhase = ''rm -f *.png && ./repro.sh'';
	installPhase = ''mkdir -p $out && mv *.png $out'';
	dontFixup = true;
}
```
---
output of `./repro.sh` (Manjaro):
```
=====
Version: ImageMagick 7.1.0-27 Q16-HDRI x86_64 2022-03-04 https://imagemagick.org
Copyright: (C) 1999 ImageMagick Studio LLC
License: https://imagemagick.org/script/license.php
Features: Cipher DPC HDRI Modules OpenCL OpenMP(4.5) 
Delegates (built-in): bzlib cairo djvu fontconfig freetype heic jbig jng jp2 jpeg jxl lcms lqr ltdl lzma openexr pangocairo png raqm raw rsvg tiff webp wmf x xml zip zlib
Compiler: gcc (11.2)
===== simple text
simple_text.png PNG 200x50 200x50+0+0 16-bit Grayscale Gray 2765B 0.000u 0:00.000
===== Pango text
-rw-r--r-- 1 yoshi yoshi 139 Sep 27 01:52 script.pango.txt
pango_text.png PNG 150x80 150x80+0+0 16-bit sRGB 7661B 0.000u 0:00.000
=====
```
and the two images look like this:
![simple_text.png](https://user-images.githubusercontent.com/13409956/192338479-a59c7e5d-6886-41b1-be08-4c99ae49a006.png)
![pango_text.png](https://user-images.githubusercontent.com/13409956/192338497-157f8ebb-984b-4616-9166-f9125c3af999.png)
output of `nix-build --pure`:
```
[...]
=====
Version: ImageMagick 7.1.0-48 Q16-HDRI x86_64 c1ca24765:20220910 https://imagemagick.org
Copyright: (C) 1999 ImageMagick Studio LLC
License: https://imagemagick.org/script/license.php
Features: Cipher DPC HDRI OpenMP(4.5) 
Delegates (built-in): bzlib cairo djvu fontconfig freetype heic jng jp2 jpeg jxl lcms lqr lzma openexr png raw rsvg tiff webp x xml zlib
Compiler: gcc (11.3)
===== simple text
Fontconfig error: Cannot load default config file: No such file: (null)
Fontconfig error: No writable cache directories
Fontconfig error: No writable cache directories
Fontconfig error: No writable cache directories
Fontconfig error: No writable cache directories
simple_text.png PNG 200x50 200x50+0+0 16-bit Grayscale Gray 2287B 0.000u 0:00.000
===== Pango text
-rw-r--r-- 1 nixbld nixbld 139 Jan  1  1970 script.pango.txt
magick: unable to open image '@script.pango.txt': No such file or directory @ error/blob.c/OpenBlob/3568.
magick: no decode delegate for this image format `PANGO' @ error/constitute.c/ReadImage/741.
identify: unable to open image 'pango_text.png': No such file or directory @ error/blob.c/OpenBlob/3568.
=====
[...]
```
As you can see, the current version of IM is able to generate `simple_text.png` correctly, but not `pango_text.png`.

But the `--with-pango` fix *does* enable Pango support! I'm not sure what I was doing before, whether I had a rogue copy in my environment, or maybe I'd just assumed that error message == failure, as the same fontconfig errors appear during the Pango text generation with the fix applied.
```
[...]
===== Pango text
-rw-r--r-- 1 nixbld nixbld 139 Jan  1  1970 script.pango.txt
Fontconfig error: Cannot load default config file: No such file: (null)
Fontconfig error: No writable cache directories
Fontconfig error: No writable cache directories
Fontconfig error: No writable cache directories
Fontconfig error: No writable cache directories
pango_text.png PNG 150x80 150x80+0+0 16-bit Grayscale Gray 2754B 0.000u 0:00.000
=====
[...]
```
So in summary, my first commit enables Pango support, albeit with only DejaVu Sans (`` doesn't seem to accept absolute paths), and my second commit is useless. If I install the patched `imagemagick` in my environment and run it outside the Nix sandbox, I'm able to use my non-Nix system fonts.
