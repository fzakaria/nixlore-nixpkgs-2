From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Reference on `xgcc-*-libgcc` package
Date: Tue, 25 Apr 2023 06:00:37 +0000
Message-ID: <227981.c1521194515@nixpkgs.nixlore.dev>
In-Reply-To: <227981@nixpkgs.nixlore.dev>
References: <227981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227981#issuecomment-1521194515
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for responding so quickly, @amjoseph-nixpkgs!

> Correct. That is not a bug.
> 
> Glibc has required libgcc for over a decade by now; we simply weren't packaging it separately.

I guess I didn't convey what's the issue: I'm well aware that you added a dedicated package intentionally. I'm just not sure how I could get a reference to that package which is now part of almost any closure.

>> Is there any way I can get a reference on xgcc-*-libgcc to add the package to `BindReadOnlyPaths=`?
>
> I don't use systemd or NixOS, so maybe this makes no sense, but can't you just use `stdenv.cc.cc.libgcc or null`?

That would be totally acceptable to me, yes! However, that's not the correct package:

```ShellSession
$ nix why-depends github:nixos/nixpkgs/5f57c2e#hello github:nixos/nixpkgs/5f57c2e#stdenv.cc.cc.libgcc
'github:nixos/nixpkgs/5f57c2e#hello' does not depend on 'github:nixos/nixpkgs/5f57c2e#stdenv.cc.cc.libgcc'
$ nix build --print-out-paths --no-link github:nixos/nixpkgs/5f57c2e#stdenv.cc.cc.libgcc
/nix/store/5vw1jps97aj3r76rkj7jmq8wijssipji-gcc-12.2.0-libgcc
```

The required dependency is `xgcc-12.2.0-libgcc`, not `gcc-12.2.0-libgcc`:

```ShellSession
$ nix path-info -r $(nix build --print-out-paths --no-link github:nixos/nixpkgs/5f57c2e#hello) | grep "libgcc"
/nix/store/inc9pp65rs7nxi3pv0mm35kj4arp9v67-xgcc-12.2.0-libgcc
$ nix why-depends github:nixos/nixpkgs/5f57c2e#hello /nix/store/inc9pp65rs7nxi3pv0mm35kj4arp9v67-xgcc-12.2.0-libgcc
/nix/store/jfyz86p3fgpadwxc16gzvwar6sh42gvw-hello-2.12.1
└───/nix/store/qgfa76mgh1m1376npkwbmlsdwycl96k1-glibc-2.35-224
    └───/nix/store/inc9pp65rs7nxi3pv0mm35kj4arp9v67-xgcc-12.2.0-libgcc
```
