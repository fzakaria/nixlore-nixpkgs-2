From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pulseaudioFull: fix wrapGApp wrapping, fix vm tests
Date: Sat, 23 Jul 2022 12:39:08 +0000
Message-ID: <180976.c1193118948@nixpkgs.nixlore.dev>
In-Reply-To: <180976@nixpkgs.nixlore.dev>
References: <180976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180976#issuecomment-1193118948
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for implementing your idea. I've successfully integrated your modified pulseaudio into my system, audio still works fine. But I still struggle a bit with understanding what happens there:

```console

$ ls -lsh /nix/store/4f9zi1250bcm869kk6c3zgqpci9ysgmj-pulseaudio-15.0/.bin-unwrapped 
insgesamt 488K
 84K -r-xr-xr-x 1 root root  83K  1. Jan 1970  pacat
 44K -r-xr-xr-x 1 root root  43K  1. Jan 1970  pacmd
112K -r-xr-xr-x 1 root root 111K  1. Jan 1970  pactl
4,0K -r-xr-xr-x 1 root root 2,4K  1. Jan 1970  padsp
4,0K -r-xr-xr-x 1 root root 2,1K  1. Jan 1970  pa-info
4,0K lrwxrwxrwx 1 root root    5  1. Jan 1970  pamon -> pacat
4,0K lrwxrwxrwx 1 root root    5  1. Jan 1970  paplay -> pacat
4,0K lrwxrwxrwx 1 root root    5  1. Jan 1970  parec -> pacat
4,0K lrwxrwxrwx 1 root root    5  1. Jan 1970  parecord -> pacat
 44K -r-xr-xr-x 1 root root  44K  1. Jan 1970  pasuspender
 40K -r-xr-xr-x 1 root root  38K  1. Jan 1970  pax11publish
136K -r-xr-xr-x 1 root root 134K  1. Jan 1970  pulseaudio
4,0K -r-xr-xr-x 1 root root 2,7K  1. Jan 1970  start-pulseaudio-x11

$ ls -lsh /nix/store/4f9zi1250bcm869kk6c3zgqpci9ysgmj-pulseaudio-15.0/bin           
insgesamt 208K
16K -r-xr-xr-x 1 root root 16K  1. Jan 1970  pacat
16K -r-xr-xr-x 1 root root 16K  1. Jan 1970  pacmd
16K -r-xr-xr-x 1 root root 16K  1. Jan 1970  pactl
16K -r-xr-xr-x 1 root root 16K  1. Jan 1970  padsp
16K -r-xr-xr-x 1 root root 16K  1. Jan 1970  pa-info
16K -r-xr-xr-x 1 root root 16K  1. Jan 1970  pamon
16K -r-xr-xr-x 1 root root 16K  1. Jan 1970  paplay
16K -r-xr-xr-x 1 root root 16K  1. Jan 1970  parec
16K -r-xr-xr-x 1 root root 16K  1. Jan 1970  parecord
16K -r-xr-xr-x 1 root root 16K  1. Jan 1970  pasuspender
16K -r-xr-xr-x 1 root root 16K  1. Jan 1970  pax11publish
16K -r-xr-xr-x 1 root root 16K  1. Jan 1970  pulseaudio
16K -r-xr-xr-x 1 root root 16K  1. Jan 1970  start-pulseaudio-x11

$ file /nix/store/4f9zi1250bcm869kk6c3zgqpci9ysgmj-pulseaudio-15.0/.bin-unwrapped/pulseaudio
/nix/store/4f9zi1250bcm869kk6c3zgqpci9ysgmj-pulseaudio-15.0/.bin-unwrapped/pulseaudio: ELF 64-bit LSB executable, x86-64, version 1 (SYSV), dynamically linked, interpreter /nix/store/d2bpliayddadf6lx6l1i04w265gqw8n6-glibc-2.34-210/lib/ld-linux-x86-64.so.2, for GNU/Linux 2.6.32, with debug_info, not stripped

$ file /nix/store/4f9zi1250bcm869kk6c3zgqpci9ysgmj-pulseaudio-15.0/bin/pulseaudio           
/nix/store/4f9zi1250bcm869kk6c3zgqpci9ysgmj-pulseaudio-15.0/bin/pulseaudio: ELF 64-bit LSB executable, x86-64, version 1 (SYSV), dynamically linked, interpreter /nix/store/d2bpliayddadf6lx6l1i04w265gqw8n6-glibc-2.34-210/lib/ld-linux-x86-64.so.2, for GNU/Linux 2.6.32, not stripped
```

Didn't `wrapGApps` use to create wrapper **bash scripts**? Somehow both `pulseaudio` files in `.bin-unwrapped/` as well as in `bin/` are identified as ELF binaries, not scripts. Additionally, none of them is a symlink. The files do differ in size though.

Once I understand what's going on there, I additionally suggest to only enable that symlink-wrapper dance when it's actually needed, based on the same condition like for including wrapGApps.
