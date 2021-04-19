From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mbedtls: 2.16.9 -> 2.26.0
Date: Mon, 19 Apr 2021 00:58:19 +0000
Message-ID: <119838.c822102071@nixpkgs.nixlore.dev>
In-Reply-To: <119838@nixpkgs.nixlore.dev>
References: <119838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119838#issuecomment-822102071
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On my machine (x86-64):
```
> nix-shell -p nixpkgs-review --run "nixpkgs-review pr 119838"
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/119838/head:refs/nixpkgs-review/1
From https://github.com/NixOS/nixpkgs
 + fe938d5ab5f...ac271763167 refs/pull/119838/head -> refs/nixpkgs-review/1  (forced update)
$ git worktree add /home/skainswo/.cache/nixpkgs-review/pr-119838/nixpkgs 5cacbc77323d3871c2fbdad33f6f216bd65bfdaf
Preparing worktree (detached HEAD 5cacbc77323)
Updating files: 100% (25459/25459), done.
HEAD is now at 5cacbc77323 Merge pull request #119823 from dotlambda/pytest-subprocess-1.1.10
$ nix-env -f /home/skainswo/.cache/nixpkgs-review/pr-119838/nixpkgs -qaP --xml --out-path --show-trace
$ git merge --no-commit ac27176316752d40f61e29f6efbfd9932e384746
Automatic merge went well; stopped before committing as requested
$ nix-env -f /home/skainswo/.cache/nixpkgs-review/pr-119838/nixpkgs -qaP --xml --out-path --show-trace --meta
41 packages updated:
bctoolbox belcard belle-sip belr bzrtp dislocker dolphin-emu dolphin-emu gauche gauche-bootstrap haxe haxe haxe hiawatha hxcpp hxcs hxjava hxnodejs liblinphone lime linphone-desktop lutris lutris polarssl (2.16.9 → 2.26.0) mbedtls (2.16.9 → 2.26.0) mediastreamer2 msilbc msopenh264-unstable neko obs-gstreamer obs-move-transition obs-multi-rtmp obs-ndi obs-studio obs-v4l2sink obs-wlrobs ortp privoxy shadowsocks-libev trx yojimbo

$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /home/skainswo/.cache/nixpkgs-review/pr-119838/build.nix
error: builder for '/nix/store/m7hb15a97j5mzlfsl5bqj3vwic5fnyl3-InstallNDISDK_v4_Linux.tar.gz.drv' failed with exit code 1;
       last 10 log lines:
       >
       >   https://ndi.tv/sdk/
       >
       > Once you have downloaded the file, please use the following command and
       > re-run the installation:
       >
       >   $ nix-prefetch-url file://$PWD/InstallNDISDK_v4_Linux.tar.gz
       >
       > ***
       >
       For full logs, run 'nix log /nix/store/m7hb15a97j5mzlfsl5bqj3vwic5fnyl3-InstallNDISDK_v4_Linux.tar.gz.drv'.
error: 1 dependencies of derivation '/nix/store/m8pmsh9l5w1ah8mv58lbcr8dvda27sbx-ndi-4.drv' failed to build
error: builder for '/nix/store/rzzsfw4b3aq2i2vvycfxk072vwdps8md-scout-runtime-0.20201203.1.tar.gz.drv' failed with exit code 1;
       last 7 log lines:
       >
       > trying https://repo.steampowered.com/steamrt-images-scout/snapshots/0.20201203.1/steam-runtime.tar.xz
       > curl: Can't open
       > curl: '/nix/store/0yd9cm656yl63q2wg76il267l9gcnac6-scout-runtime-0.20201203.1.t
       > curl: ar.gz'!
       > curl: (23) Failed writing received data to disk/application
       > error: cannot download scout-runtime-0.20201203.1.tar.gz from any mirror
       For full logs, run 'nix log /nix/store/rzzsfw4b3aq2i2vvycfxk072vwdps8md-scout-runtime-0.20201203.1.tar.gz.drv'.
error: 1 dependencies of derivation '/nix/store/i13s2dq882k0c02ibxlys2l2wch1ibj3-steam-runtime-0.20201203.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/2269pg5x87hizl7qllchajy1r7s8w8hp-steam-runtime-wrapped.drv' failed to build
error: 1 dependencies of derivation '/nix/store/g6s53zsrdlia2q4np3chb3iycmv6a7x4-steam-usr-multi.drv' failed to build
error: 1 dependencies of derivation '/nix/store/vvwm6yzwjbp358msvzxy8947lhhqar9y-obs-ndi-4.9.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/p33my824kcshkqmqd1dj19dmn8gxx4hw-steam-fhs.drv' failed to build
error: 1 dependencies of derivation '/nix/store/mflgg9vld7hk7zva7zvmvvxd8vssyk3h-steam.drv' failed to build
error: 1 dependencies of derivation '/nix/store/4ydlpqzajcm2jkhil6sscj70ab95804h-steam.drv' failed to build
error: 1 dependencies of derivation '/nix/store/n91mi1vl30m7h6kkl2s9hr47pi7657mz-lutris-usr-target.drv' failed to build
error: 1 dependencies of derivation '/nix/store/v1jaa0hagapcavjxd336913hyd20f7sy-lutris-fhs.drv' failed to build
error: 1 dependencies of derivation '/nix/store/0xf095vw99bqkd4mm3v8nd9z31yyzyxq-lutris.drv' failed to build
error: 1 dependencies of derivation '/nix/store/j3gq6plkvhh8vncdlm066fc2fzi43wmm-lutris.drv' failed to build
error: 2 dependencies of derivation '/nix/store/kjbydgl6kws71lyn24m8ajdw1jn21bgs-env.drv' failed to build

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/119838

2 packages failed to build:
lutris obs-ndi

38 packages built:
bctoolbox belcard belle-sip belr bzrtp dislocker dolphinEmu dolphinEmuMaster gauche gaucheBootstrap haxe haxePackages.hxcpp haxePackages.hxcs haxePackages.hxjava haxePackages.hxnodejs_4 haxe_3_2 haxe_3_4 hiawatha liblinphone lime linphone lutris-free mbedtls mediastreamer mediastreamer-openh264 msilbc neko obs-gstreamer obs-move-transition obs-multi-rtmp obs-studio obs-v4l2sink obs-wlrobs ortp privoxy shadowsocks-libev trx yojimbo

error: build log of '/nix/store/j3gq6plkvhh8vncdlm066fc2fzi43wmm-lutris.drv' is not available
error: build log of '/nix/store/vvwm6yzwjbp358msvzxy8947lhhqar9y-obs-ndi-4.9.1.drv' is not available
$ nix-shell /home/skainswo/.cache/nixpkgs-review/pr-119838/shell.nix

[nix-shell:~/.cache/nixpkgs-review/pr-119838]$ 
```

Looks like the obs-ndi failure is due to it requiring a license to be accepted or something. `lutris` seems to be due to a network error.
