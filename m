From: "FavoritoHJS" <FavoritoHJS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: optipng appears to corrupt files larger than 8MB, likely due to being built with the wrong version of libpng
Date: Thu, 07 Sep 2023 04:27:23 +0000
Message-ID: <253780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253780
X-GitHub-Login: FavoritoHJS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
when trying to optimize a file larger than 8MB, then invoking OptiPNG on it again (such as from an "all files" script", it fails with a Warning with random text.

trying to `--fix` said warning results in the image getting permanently corrupted.

this is probably because `optipng` pulls in `libpng` that uses libpng 1.2.59 and not `libpng-apng` which uses libpng 1.6.39

### Steps To Reproduce
Steps to reproduce the behavior:
1. Get a very large PNG file - 8MB or higher should work.
2. Try to optimize the file using OptiPNG
3. Try to optimize the file again.
4. File has a "recoverable error".
5. Run `optipng -v`
6. It says libpng 1.2.59, instead of a newer version.

### Expected behavior

files to not be corrupted, optipng -v outputing a version of libpng newer than 1.2.59

### Screenshots
how about logshots
```
[nix-shell:~/Pictures]$ optipng badtest4\ \(copy\ 1\).png 
** Processing: badtest4 (copy 1).png
2000x2000 pixels, 3x8 bits/pixel, RGB
Input IDAT size = 8359198 bytes
Input file size = 8372275 bytes

Trying:
                               
Output IDAT size = 8359198 bytes (no change)
Output file size = 8360035 bytes (12240 bytes = 0.15% decrease)


[nix-shell:~/Pictures]$ optipng badtest4\ \(copy\ 1\).png 
** Processing: badtest4 (copy 1).png
Warning: 
2000x2000 pixels, 3x8 bits/pixel, RGB
Reducing image to 1 bit/pixel, 1 color in palette
Recoverable errors found in input. Rerun OptiPNG with -fix enabled.
Error: Previous error(s) not fixed

** Status report
1 file(s) have been processed.
1 error(s) have been encountered.

[nix-shell:~/Pictures]$ optipng -v
OptiPNG version 0.7.7
Copyright (C) 2001-2017 Cosmin Truta and the Contributing Authors.

This program is open-source software. See LICENSE for more details.

Portions of this software are based in part on the work of:
  Jean-loup Gailly and Mark Adler (zlib)
  Glenn Randers-Pehrson and the PNG Development Group (libpng)
  Miyasaka Masaru (BMP support)
  David Koblas (GIF support)

Using libpng version 1.2.59 and zlib version 1.2.13
```

### Additional context
see https://github.com/NixOS/nixpkgs/blob/4077a0e4ac3356222bc1f0a070af7939c3098535/pkgs/tools/graphics/optipng/default.nix#L1C32-L1C32

i suspect the file too large causing problems part will apply to any software that uses this libpng. maybe deprecate the package?

### Notify maintainers

@Ericson2314 @fpletz @the-kenny 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[nix-shell:~/Pictures]$ nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.4.6, NixOS, 23.05 (Stoat), 23.05.2422.391e8db1f06`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos-23.05"`
 - channels(hjs): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/253780
