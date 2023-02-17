From: "mpasternacki" <mpasternacki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: amdvlk
Date: Fri, 17 Feb 2023 11:37:00 +0000
Message-ID: <216294.c1434517868@nixpkgs.nixlore.dev>
In-Reply-To: <216294@nixpkgs.nixlore.dev>
References: <216294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216294#issuecomment-1434517868
X-GitHub-Login: mpasternacki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The comment in gpurt doesn't help much: LTO is disabled by default in directx-shader-compiler, and the other cmake option is already set.

I noticed that at least in my case `dxc` is segfaulting when building 32-bit `amdvlk`:
```
[Feb17 10:38] dxc[2850619]: segfault at 0 ip 00000000f6cefad1 sp 00000000ffff1984 error 4 in libdxcompiler.so.3.7[f614c000+184e000] likely on CPU 10 (core 13, socket 0)
[  +0.000017] Code: ff 83 ec 0c 89 46 3c 8b 46 04 89 3e 83 e0 03 09 f8 89 46 04 0f b6 85 47 fe ff ff 88 46 40 8b 85 7c fe ff ff 8d 98 9c 01 00 00 <8b> 07 57 ff 50 10 83 c4 0c 50 53 ff b5 20 fe ff ff 8b 9d 88 fe ff
[  +0.906522] dxc[2850797]: segfault at 0 ip 00000000f6cefad1 sp 00000000ffff2d54 error 4 in libdxcompiler.so.3.7[f614c000+184e000] likely on CPU 1 (core 1, socket 0)
[  +0.000016] Code: ff 83 ec 0c 89 46 3c 8b 46 04 89 3e 83 e0 03 09 f8 89 46 04 0f b6 85 47 fe ff ff 88 46 40 8b 85 7c fe ff ff 8d 98 9c 01 00 00 <8b> 07 57 ff 50 10 83 c4 0c 50 53 ff b5 20 fe ff ff 8b 9d 88 fe ff
[  +0.026606] dxc[2850803]: segfault at 0 ip 00000000f6cefad1 sp 00000000ffff2d44 error 4 in libdxcompiler.so.3.7[f614c000+184e000] likely on CPU 4 (core 5, socket 0)
[  +0.000016] Code: ff 83 ec 0c 89 46 3c 8b 46 04 89 3e 83 e0 03 09 f8 89 46 04 0f b6 85 47 fe ff ff 88 46 40 8b 85 7c fe ff ff 8d 98 9c 01 00 00 <8b> 07 57 ff 50 10 83 c4 0c 50 53 ff b5 20 fe ff ff 8b 9d 88 fe ff
[  +0.675123] dxc[2850883]: segfault at 0 ip 00000000f6cefad1 sp 00000000ffff2d24 error 4 in libdxcompiler.so.3.7[f614c000+184e000] likely on CPU 9 (core 12, socket 0)
[  +0.000017] Code: ff 83 ec 0c 89 46 3c 8b 46 04 89 3e 83 e0 03 09 f8 89 46 04 0f b6 85 47 fe ff ff 88 46 40 8b 85 7c fe ff ff 8d 98 9c 01 00 00 <8b> 07 57 ff 50 10 83 c4 0c 50 53 ff b5 20 fe ff ff 8b 9d 88 fe ff
```
I don't understand graphic drivers plumbing or what's going on in that build, but thanks to @Flakebi's bisect I tried to just build 32-bit directx-shader-compiler with older gcc and it builds now (it also builds gcc11, but it's still better than a failing build). Here's the overlay:
```nix
final: prev: {
  pkgsi686Linux = prev.pkgsi686Linux.extend (pfinal: pprev: {
    directx-shader-compiler = pprev.directx-shader-compiler.override {stdenv = pfinal.gcc11Stdenv;};
  });
}
```
