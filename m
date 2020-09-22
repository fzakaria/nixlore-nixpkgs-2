From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: use gold linker to speedup build
Date: Tue, 22 Sep 2020 00:36:03 +0000
Message-ID: <98331.c696452955@nixpkgs.nixlore.dev>
In-Reply-To: <98331@nixpkgs.nixlore.dev>
References: <98331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98331#issuecomment-696452955
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With BFD ld (both listings manually cleaned from non-elf)
```
[avn@bulldozer:pts/7]~/nixos/nixpkgs% ls -la /nix/store/dvm88pk05kglwz36hmf1jzm12v6m511v-firefox-unwrapped-80.0.1/lib/firefox/
total 78M
417K -r-xr-xr-x     2 root root 668K Jan  1  1970 firefox
417K -r-xr-xr-x     2 root root 635K Jan  1  1970 firefox-bin
 25K -r-xr-xr-x     2 root root  42K Jan  1  1970 liblgpllibs.so
985K -r-xr-xr-x     2 root root 1,8M Jan  1  1970 libmozavcodec.so
125K -r-xr-xr-x     2 root root 203K Jan  1  1970 libmozavutil.so
4,5K -r-xr-xr-x     2 root root  14K Jan  1  1970 libmozgtk.so
 93K -r-xr-xr-x     2 root root 147K Jan  1  1970 libmozsandbox.so
681K -r-xr-xr-x     2 root root 896K Jan  1  1970 libmozsqlite3.so
8,5K -r-xr-xr-x     2 root root  18K Jan  1  1970 libmozwayland.so
 62M -r-xr-xr-x     2 root root 106M Jan  1  1970 libxul.so
421K -r-xr-xr-x     2 root root 639K Jan  1  1970 pingsender
413K -r-xr-xr-x     2 root root 627K Jan  1  1970 plugin-container
```

With ld.gold:
```
[avn@bulldozer:pts/7]~/nixos/nixpkgs% ls -la /nix/store/h48wy8rk885lcjj4fp6z878711n6jxg6-firefox-unwrapped-80.0.1/lib/firefox/                                                
total 78M
417K -r-xr-xr-x     2 root root 656K Jan  1  1970 firefox
413K -r-xr-xr-x     2 root root 627K Jan  1  1970 firefox-bin
 25K -r-xr-xr-x     2 root root  43K Jan  1  1970 liblgpllibs.so
989K -r-xr-xr-x     2 root root 1,8M Jan  1  1970 libmozavcodec.so
125K -r-xr-xr-x     2 root root 203K Jan  1  1970 libmozavutil.so
4,5K -r-xr-xr-x     2 root root 6,0K Jan  1  1970 libmozgtk.so
 93K -r-xr-xr-x     2 root root 151K Jan  1  1970 libmozsandbox.so
685K -r-xr-xr-x     2 root root 900K Jan  1  1970 libmozsqlite3.so
4,5K -r-xr-xr-x     2 root root  11K Jan  1  1970 libmozwayland.so
 62M -r-xr-xr-x     2 root root 107M Jan  1  1970 libxul.so
417K -r-xr-xr-x     2 root root 631K Jan  1  1970 pingsender
409K -r-xr-xr-x     2 root root 619K Jan  1  1970 plugin-container
```

I am not sure what should be preffered here -- build time/builder memory consumption or final executables size
(I will check one more time with exact with/without builds, but it take some time)
