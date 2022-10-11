From: "zero-one01" <zero-one01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MythTV: 31.0 -> 32.0
Date: Tue, 11 Oct 2022 15:57:58 +0000
Message-ID: <190082.c1274925671@nixpkgs.nixlore.dev>
In-Reply-To: <190082@nixpkgs.nixlore.dev>
References: <190082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/190082#issuecomment-1274925671
X-GitHub-Login: zero-one01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

started working on this, bump for version is [here](https://github.com/zero-one01/nixpkgs/tree/fix-190082), but doesn't build yet on NixOS master branch. first quick look on the error tells something about _FFmpeg_ and _impure path_ (see below). I'll check this later as my first priority is getting it to build and run on NixOS 22.05

@kleytr6s the log reading is a bit confusion, you have to append `--extra-experimental-features nix-command` literally ([source](https://discourse.nixos.org/t/error-experimental-nix-feature-nix-command-is-disabled/18089)). so your command from the example you provided would be `nix log /nix/store/i7hayl96078skrs46yksjqxjsh31cmfv-mythtv-31.0.drv --extra-experimental-features nix-command`

```
rm -f libmythexiv2-0.28.so.32.0.0 libmythexiv2-0.28.so libmythexiv2-0.28.so.32 libmythexiv2-0.28.so.32.0
g++ -Wl,--as-needed -Wl,-z,noexecstack -L/opt/vc/lib/ -Wl,--warn-common -Wl,-rpath-link,/external/FFmpeg/libpostproc:/external/FFmpeg/libswresample:/external/F>
impure path `/external/FFmpeg/libpostproc:/external/FFmpeg/libswresample:/external/FFmpeg/libswscale:/external/FFmpeg/libavfilter:/external/FFmpeg/libavdevice:>
collect2: error: ld returned 1 exit status
make[2]: *** [Makefile:493: libmythexiv2-0.28.so.32.0.0] Error 1
make[2]: Leaving directory '/build/source/mythtv/external/libexiv2'
make[1]: *** [Makefile:35: libexiv2-all] Error 2
make[1]: Leaving directory '/build/source/mythtv/external'
make: *** [Makefile:66: external] Error 2
```
