From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: appimage-run can't run appimages containing /bin/sh
Date: Tue, 24 Nov 2020 12:37:26 +0000
Message-ID: <101137.c732947602@nixpkgs.nixlore.dev>
In-Reply-To: <101137@nixpkgs.nixlore.dev>
References: <101137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101137#issuecomment-732947602
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$  DEBUG=1 result/bin/appimage-run /tmp/hello-x86_64.AppImage
+ PATH=/nix/store/2jysm3dfsgby5sw5jgj43qjrb5v79ms9-bash-4.4-p23/bin:/nix/store/p792j5f44l3f0xi7ai5jllwnxqwnka88-binutils-2.31.1/bin:/nix/store/w9wc0d31p4z93cbgxijws03j5s2c4gyf-coreutils-8.31/bin:/nix/store/4z79ipgxqn80ns7mpax25zmb77i3ndfw-gawk-5.1.0/bin:/nix/store/g6dki535a92vwkxi4kp2mrh1k7h27sqj-libarchive-3.4.3/bin:/nix/store/1rs3mrsazr0726s5s46bl6pzwn86bx2x-pv-1.6.6/bin:/nix/store/d1280w4xnslh7v2vmhgv3sw2rryqrgnc-squashfs-4.4/bin:/run/wrappers/bin:/usr/bin:/usr/sbin:/home/symphorien/bin:/run/wrappers/bin:/home/symphorien/.nix-profile/bin:/etc/profiles/per-user/symphorien/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin
+ apprun_opt=true
+ getopts x:w:dh option
+ shift 0
+ '[' -n '' ']'
++ realpath /tmp/hello-x86_64.AppImage
+ APPIMAGE=/tmp/hello-x86_64.AppImage
+ shift
+ '[' -n '' ']'
+ '[' -n true ']'
+ '[' -f /tmp/hello-x86_64.AppImage ']'
+ apprun
++ sha256sum /tmp/hello-x86_64.AppImage
++ awk '{print $1}'
+ SHA256=6f5629ad84924490844e39e1f0017b13450ef19e10c4eee0eb01c08958997cf2
+ export APPDIR=/home/symphorien/.cache/appimage-run/6f5629ad84924490844e39e1f0017b13450ef19e10c4eee0eb01c08958997cf2
+ APPDIR=/home/symphorien/.cache/appimage-run/6f5629ad84924490844e39e1f0017b13450ef19e10c4eee0eb01c08958997cf2
+ '[' -x /home/symphorien/.cache/appimage-run/6f5629ad84924490844e39e1f0017b13450ef19e10c4eee0eb01c08958997cf2/squashfs-root ']'
+ '[' '!' -x /home/symphorien/.cache/appimage-run/6f5629ad84924490844e39e1f0017b13450ef19e10c4eee0eb01c08958997cf2 ']'
++ dirname /home/symphorien/.cache/appimage-run/6f5629ad84924490844e39e1f0017b13450ef19e10c4eee0eb01c08958997cf2
+ mkdir -p /home/symphorien/.cache/appimage-run
+ unpack /tmp/hello-x86_64.AppImage /home/symphorien/.cache/appimage-run/6f5629ad84924490844e39e1f0017b13450ef19e10c4eee0eb01c08958997cf2
+ local src=/tmp/hello-x86_64.AppImage
+ local out=/home/symphorien/.cache/appimage-run/6f5629ad84924490844e39e1f0017b13450ef19e10c4eee0eb01c08958997cf2
++ readelf -h /tmp/hello-x86_64.AppImage
++ awk 'NR==2{print $10$11;}'
+ local appimageSignature=4149
++ readelf -h /tmp/hello-x86_64.AppImage
++ awk 'NR==2{print $12;}'
+ local appimageType=02
+ '[' 4149 '!=' 4149 ']'
+ case "$appimageType" in
++ readelf -h /tmp/hello-x86_64.AppImage
++ awk 'NR==13{e_shoff=$5} NR==18{e_shentsize=$5} NR==19{e_shnum=$5} END{print e_shoff+e_shentsize*e_shnum}'
+ offset=0
++ basename /tmp/hello-x86_64.AppImage
+ echo 'Uncompress hello-x86_64.AppImage of type 02 @ offset 0'
Uncompress hello-x86_64.AppImage of type 02 @ offset 0
+ unsquashfs -q -d /home/symphorien/.cache/appimage-run/6f5629ad84924490844e39e1f0017b13450ef19e10c4eee0eb01c08958997cf2 -o 0 /tmp/hello-x86_64.AppImage
Can't find a SQUASHFS superblock on /tmp/hello-x86_64.AppImage
+ chmod go-w /home/symphorien/.cache/appimage-run/6f5629ad84924490844e39e1f0017b13450ef19e10c4eee0eb01c08958997cf2
chmod: cannot access '/home/symphorien/.cache/appimage-run/6f5629ad84924490844e39e1f0017b13450ef19e10c4eee0eb01c08958997cf2': No such file or directory
++ basename /tmp/hello-x86_64.AppImage
+ echo 'hello-x86_64.AppImage is now installed in /home/symphorien/.cache/appimage-run/6f5629ad84924490844e39e1f0017b13450ef19e10c4eee0eb01c08958997cf2'
hello-x86_64.AppImage is now installed in /home/symphorien/.cache/appimage-run/6f5629ad84924490844e39e1f0017b13450ef19e10c4eee0eb01c08958997cf2
+ export PATH=/nix/store/2jysm3dfsgby5sw5jgj43qjrb5v79ms9-bash-4.4-p23/bin:/nix/store/p792j5f44l3f0xi7ai5jllwnxqwnka88-binutils-2.31.1/bin:/nix/store/w9wc0d31p4z93cbgxijws03j5s2c4gyf-coreutils-8.31/bin:/nix/store/4z79ipgxqn80ns7mpax25zmb77i3ndfw-gawk-5.1.0/bin:/nix/store/g6dki535a92vwkxi4kp2mrh1k7h27sqj-libarchive-3.4.3/bin:/nix/store/1rs3mrsazr0726s5s46bl6pzwn86bx2x-pv-1.6.6/bin:/nix/store/d1280w4xnslh7v2vmhgv3sw2rryqrgnc-squashfs-4.4/bin:/run/wrappers/bin:/usr/bin:/usr/sbin:/home/symphorien/bin:/run/wrappers/bin:/home/symphorien/.nix-profile/bin:/etc/profiles/per-user/symphorien/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin:/home/symphorien/src/nixpkgs/usr/bin
+ PATH=/nix/store/2jysm3dfsgby5sw5jgj43qjrb5v79ms9-bash-4.4-p23/bin:/nix/store/p792j5f44l3f0xi7ai5jllwnxqwnka88-binutils-2.31.1/bin:/nix/store/w9wc0d31p4z93cbgxijws03j5s2c4gyf-coreutils-8.31/bin:/nix/store/4z79ipgxqn80ns7mpax25zmb77i3ndfw-gawk-5.1.0/bin:/nix/store/g6dki535a92vwkxi4kp2mrh1k7h27sqj-libarchive-3.4.3/bin:/nix/store/1rs3mrsazr0726s5s46bl6pzwn86bx2x-pv-1.6.6/bin:/nix/store/d1280w4xnslh7v2vmhgv3sw2rryqrgnc-squashfs-4.4/bin:/run/wrappers/bin:/usr/bin:/usr/sbin:/home/symphorien/bin:/run/wrappers/bin:/home/symphorien/.nix-profile/bin:/etc/profiles/per-user/symphorien/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin:/home/symphorien/src/nixpkgs/usr/bin
+ wrap
+ cd /home/symphorien/.cache/appimage-run/6f5629ad84924490844e39e1f0017b13450ef19e10c4eee0eb01c08958997cf2
/usr/bin/appimage-exec.sh: line 74: cd: /home/symphorien/.cache/appimage-run/6f5629ad84924490844e39e1f0017b13450ef19e10c4eee0eb01c08958997cf2: No such file or directory
+ exit
```
the fact that offset is 0 looks wrong
```
++ readelf -h /tmp/hello-x86_64.AppImage
++ awk 'NR==13{e_shoff=$5} NR==18{e_shentsize=$5} NR==19{e_shnum=$5} END{print e_shoff+e_shentsize*e_shnum}'
+ offset=0
```
