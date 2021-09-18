From: "jasoncarr0" <jasoncarr0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failures to build with remote builders (aborted)
Date: Sat, 18 Sep 2021 06:06:11 +0000
Message-ID: <138369.c922210293@nixpkgs.nixlore.dev>
In-Reply-To: <138369@nixpkgs.nixlore.dev>
References: <138369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138369#issuecomment-922210293
X-GitHub-Login: jasoncarr0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to run into this on a seemingly unrelated package, so this is likely a bug somewhere else.

Possibly, there are usability bugs in that some packages are not marked to require local. Another new example

```
make[2]: Entering directory '/build/font-bh-100dpi-1.0.3'
/nix/store/86p23xc7p5567jmgqxzwr1qb9kzxvl9x-mkfontscale-1.2.1/bin/mkfontdir /nix/store/8fl550w74c7rkrhdghb7nzw28h0azrky-font-bh-100dpi-1.0.3/lib/X11/fonts/100dpi
copying path '/nix/store/bmaj5yxlvkvbkwki5s8i1jgr5ybykbfv-pulseaudio-14.2' from 'https://cache.nixos.org'...
echo "** Warning: fonts.cache not built" ; echo "** Generate this file manually on host system using fc-cache"
** Warning: fonts.cache not built
** Generate this file manually on host system using fc-cache
make[2]: Leaving directory '/build/font-bh-100dpi-1.0.3'
make[1]: Leaving directory '/build/font-bh-100dpi-1.0.3'
propagating requisites
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/8fl550w74c7rkrhdghb7nzw28h0azrky-font-bh-100dpi-1.0.3
strip is /nix/store/kmqs0wll31ylwbqkpmlgbjrn6ny3myik-binutils-2.35.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/8fl550w74c7rkrhdghb7nzw28h0azrky-font-bh-100dpi-1.0.3/lib
copying path '/nix/store/l5k02fgbs1qn2rjlp11m4g2nqa72hy0c-purpose-5.84.0' from 'https://cache.nixos.org'...
patching script interpreter paths in /nix/store/8fl550w74c7rkrhdghb7nzw28h0azrky-font-bh-100dpi-1.0.3
checking for references to /build/ in /nix/store/8fl550w74c7rkrhdghb7nzw28h0azrky-font-bh-100dpi-1.0.3...
copying 1 paths...
builder for '/nix/store/ma1df4gvcc5p53mh73crlb1qkfsjpwpx-font-bh-100dpi-1.0.3.drv' failed due to signal 6 (Aborted)
```
