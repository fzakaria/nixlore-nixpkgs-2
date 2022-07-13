From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchzip: force UTF-8 compatible locale to unpack non-ASCII symbols
Date: Wed, 13 Jul 2022 16:26:40 +0000
Message-ID: <176253.c1183431209@nixpkgs.nixlore.dev>
In-Reply-To: <176253@nixpkgs.nixlore.dev>
References: <176253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176253#issuecomment-1183431209
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

according to bisect this(ffb456ae61d1740b5b254f6d431801782d7ab0d7) broke the eval of `pkgsCross.aarch64-android.stdenv`

```
$ nix eval ".#pkgsCross.aarch64-android.stdenv.drvPath"
error: infinite recursion encountered

       at /nix/store/a2s5vi4zz6szchvry9ks215zrif1jc5m-source/pkgs/top-level/all-packages.nix:12562:8:

        12561|   gccStdenv =
        12562|     if stdenv.cc.isGNU
             |        ^
        12563|     then stdenv
(use '--show-trace' to show detailed location information)
```


found with 
```
git bisect start 06e4e9c8676 06e4e9c8676^ --
git bisect run bash -c 'nix eval ".#pkgsCross.aarch64-android.stdenv.drvPath"'
```
