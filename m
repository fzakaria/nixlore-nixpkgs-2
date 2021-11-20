From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixos-21.05` seems to have advanced without expected store paths in the cache
Date: Sat, 20 Nov 2021 01:22:50 +0000
Message-ID: <146719.c974567569@nixpkgs.nixlore.dev>
In-Reply-To: <146719@nixpkgs.nixlore.dev>
References: <146719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146719#issuecomment-974567569
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not just GHC and cachix, it's thunderbird and libreoffice too:

```
$ nix-build /nix/store/v49rvr1s1cmrgmavagga72wv1h67076x-thunderbird-unwrapped-91.3.0.drv
warning: unknown setting 'experimental-features'
these derivations will be built:
  /nix/store/v49rvr1s1cmrgmavagga72wv1h67076x-thunderbird-unwrapped-91.3.0.drv
building '/nix/store/v49rvr1s1cmrgmavagga72wv1h67076x-thunderbird-unwrapped-91.3.0.drv'...
unpacking sources
unpacking source archive /nix/store/ckv6pkvavar9n8sgjc0n6b42r2xjps5i-thunderbird-91.3.0.source.tar.xz
^Cerror: interrupted by the user

$ nix-build /nix/store/h19mzj469rffjg9ds0x4axb8xr8h1gci-libreoffice-7.1.4.2.drv
warning: unknown setting 'experimental-features'
these derivations will be built:
  /nix/store/h19mzj469rffjg9ds0x4axb8xr8h1gci-libreoffice-7.1.4.2.drv
building '/nix/store/h19mzj469rffjg9ds0x4axb8xr8h1gci-libreoffice-7.1.4.2.drv'...
unpacking sources
unpacking source archive /nix/store/zfv7vpi1988r5gg5xs93ik63pb06hhn4-libreoffice-7.1.4.2.tar.xz
^Cerror: interrupted by the user
```
