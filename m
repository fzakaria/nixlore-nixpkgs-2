From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnutar: make reproducible by default
Date: Tue, 16 Jan 2024 20:54:34 +0000
Message-ID: <107251.c1894497370@nixpkgs.nixlore.dev>
In-Reply-To: <107251@nixpkgs.nixlore.dev>
References: <107251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107251#issuecomment-1894497370
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made further investigations.

Currently, in this PR, there's an issue when doing the following:

```
$ nix build .#gnutar
$ ./result/bin/tar --help
./result/bin/tar: invalid option -- '$'
Try 'tar --help' or 'tar --usage' for more information.
```

When replacing `makeBinaryWrapper` with `makeWrapper`, the issue is gone, however, there's still an issue to build `autoconf-archive`, here are some debugging infos:

```
autoconf-archive> ++ declare -F _defaultUnpack
autoconf-archive> ++ _defaultUnpack /nix/store/pq4bmqcrz01fmb601qkmfk49454dv5m9-autoconf-archive-2023.02.20.tar.xz
autoconf-archive> ++ local fn=/nix/store/pq4bmqcrz01fmb601qkmfk49454dv5m9-autoconf-archive-2023.02.20.tar.xz
autoconf-archive> ++ local destination
autoconf-archive> ++ '[' -d /nix/store/pq4bmqcrz01fmb601qkmfk49454dv5m9-autoconf-archive-2023.02.20.tar.xz ']'
autoconf-archive> ++ case "$fn" in
autoconf-archive> ++ XZ_OPT=--threads=8
autoconf-archive> ++ xz -d
autoconf-archive> ++ tar xf - --warning=no-timestamp
autoconf-archive> /nix/store/45dz1pdhrp17gha35va4fvg3hksyhnw5-gnutar-1.35/bin/tar: You must specify one of the '-Acdtrux', '--delete' or '--test-label' options
autoconf-archive> Try '/nix/store/45dz1pdhrp17gha35va4fvg3hksyhnw5-gnutar-1.35/bin/tar --help' or
autoconf-archive> '/nix/store/45dz1pdhrp17gha35va4fvg3hksyhnw5-gnutar-1.35/bin/tar --usage' for
autoconf-archive> more information.
autoconf-archive> ++ return 1
autoconf-archive> ++ echo 'do not know how to unpack source archive /nix/store/pq4bmqcrz01fmb601qkmfk49454dv5m9-autoconf-archive-2023.02.20.tar.xz'
autoconf-archive> do not know how to unpack source archive /nix/store/pq4bmqcrz01fmb601qkmfk49454dv5m9-autoconf-archive-2023.02.20.tar.xz
autoconf-archive> ++ exit 1
autoconf-archive> + exitHandler
autoconf-archive> + exitCode=1
```

(The decompressing part is done in https://github.com/NixOS/nixpkgs/blame/b5cf705fc77b75f762ce1cb3c5391e5f373e34fa/pkgs/stdenv/generic/setup.sh#L1051)
