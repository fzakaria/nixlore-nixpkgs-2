From: "rissson" <rissson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] netdata: facilitate building netdata with cloud support
Date: Mon, 16 Nov 2020 15:01:34 +0000
Message-ID: <92782.r531391545@nixpkgs.nixlore.dev>
In-Reply-To: <92782@nixpkgs.nixlore.dev>
References: <92782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92782#pullrequestreview-531391545
X-GitHub-Login: rissson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

When testing this with Netdata 1.25.0 (basically applying your changes on top of `nixos-20.09`), it fails with
```
/nix/store/hiwz81i1g3fn3p0acjs042a4h5fri6dh-binutils-2.31.1/bin/ld: externaldeps/libwebsockets/libwebsockets.a(unix-plugins.c.o): undefined reference to symbol 'dlclose@@GLIBC_2.2.5'
  /nix/store/hiwz81i1g3fn3p0acjs042a4h5fri6dh-binutils-2.31.1/bin/ld: /nix/store/bdf8iipzya03h2amgfncqpclf6bmy3a1-glibc-2.32/lib/libdl.so.2: error adding symbols: DSO missing from command line
```
However, it works fine when building from this commit https://github.com/netdata/netdata/commit/593e1b6dbc6c979955e503d431d32c0dce1a2e09 and not using the bundled `libwebsockets`. I think we can wait for the next Netdata release to be able to use this.
