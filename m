From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] gcc: use standard builder instead of custom builder.sh
Date: Thu, 13 Jul 2023 02:42:27 +0000
Message-ID: <237856.c1633459235@nixpkgs.nixlore.dev>
In-Reply-To: <237856@nixpkgs.nixlore.dev>
References: <237856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237856#issuecomment-1633459235
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I found the problem with `gcc_multi`, so I think this PR is ready.

Since last review I have:
1. Rebased (no other changes)
2. Pushed c76e34af5cbc6364d11e64c053a9b751d901f51d which simply replaces `callPackage` with `callFile`
3. Pushed e02be1883fb2f1eacde8b193400c2168fce20737 which fixes the problem with `wineWowPackages.waylandFull.stdenv.cc.cc`.

So I think e02be1883fb2f1eacde8b193400c2168fce20737 is the only commit that needs additional review.

```
$ git rev-parse HEAD
e02be1883fb2f1eacde8b193400c2168fce20737
$ nix-instantiate . -A wineWowPackages.waylandFull.stdenv.cc.cc
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
/nix/store/3i9dfhm3kwn269gblv0clqh05lypflm6-gcc-12.3.0.drv
$ nix build -f . wineWowPackages.waylandFull.stdenv.cc.cc && echo ok
ok
```

@ofborg build wineWowPackages.waylandFull.stdenv.cc.cc
