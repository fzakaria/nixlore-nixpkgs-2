From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnutar: make reproducible by default
Date: Sat, 13 Jan 2024 11:43:34 +0000
Message-ID: <107251.c1890427491@nixpkgs.nixlore.dev>
In-Reply-To: <107251@nixpkgs.nixlore.dev>
References: <107251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107251#issuecomment-1890427491
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to fix the issue locally.

The issue is with `autoconf-archive` (`nix build .#autoconf-archive -L`).

When using `makeWrapper` in place of `makeBinaryWrapper`, the issue is:

```
gnutar> shrinking RPATHs of ELF executables and libraries in /nix/store/zk773yn6dww40qqgba17m0kp46s82a5d-gnutar-1.35
gnutar> shrinking /nix/store/zk773yn6dww40qqgba17m0kp46s82a5d-gnutar-1.35/bin/.tar-wrapped
gnutar> shrinking /nix/store/zk773yn6dww40qqgba17m0kp46s82a5d-gnutar-1.35/libexec/rmt
gnutar> checking for references to /build/ in /nix/store/zk773yn6dww40qqgba17m0kp46s82a5d-gnutar-1.35...
gnutar> gzipping man pages under /nix/store/zk773yn6dww40qqgba17m0kp46s82a5d-gnutar-1.35/share/man/
gnutar> stripping (with command strip and flags -S -p) in  /nix/store/zk773yn6dww40qqgba17m0kp46s82a5d-gnutar-1.35/libexec /nix/store/zk773yn6dww40qqgba17m0kp46s82a5d-gnutar-1.35/bin
gnutar> shrinking RPATHs of ELF executables and libraries in /nix/store/z7sscamigcy0znb0dajzmaq1q1gc9ayp-gnutar-1.35-info
gnutar> checking for references to /build/ in /nix/store/z7sscamigcy0znb0dajzmaq1q1gc9ayp-gnutar-1.35-info...
autoconf-archive> Running phase: unpackPhase
autoconf-archive> unpacking source archive /nix/store/pq4bmqcrz01fmb601qkmfk49454dv5m9-autoconf-archive-2023.02.20.tar.xz
autoconf-archive> /nix/store/zk773yn6dww40qqgba17m0kp46s82a5d-gnutar-1.35/bin/tar: You must specify one of the '-Acdtrux', '--delete' or '--test-label' options
autoconf-archive> Try '/nix/store/zk773yn6dww40qqgba17m0kp46s82a5d-gnutar-1.35/bin/tar --help' or
autoconf-archive> '/nix/store/zk773yn6dww40qqgba17m0kp46s82a5d-gnutar-1.35/bin/tar --usage' for
autoconf-archive> more information.
autoconf-archive> do not know how to unpack source archive /nix/store/pq4bmqcrz01fmb601qkmfk49454dv5m9-autoconf-archive-2023.02.20.tar.xz
error: builder for '/nix/store/jajnmfz72h271v866hzrm52sy8bhlxmx-autoconf-archive-2023.02.20.drv' failed with exit code 1;
       last 7 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/pq4bmqcrz01fmb601qkmfk49454dv5m9-autoconf-archive-2023.02.20.tar.xz
       > /nix/store/zk773yn6dww40qqgba17m0kp46s82a5d-gnutar-1.35/bin/tar: You must specify one of the '-Acdtrux', '--delete' or '--test-label' options
       > Try '/nix/store/zk773yn6dww40qqgba17m0kp46s82a5d-gnutar-1.35/bin/tar --help' or
       > '/nix/store/zk773yn6dww40qqgba17m0kp46s82a5d-gnutar-1.35/bin/tar --usage' for
       > more information.
       > do not know how to unpack source archive /nix/store/pq4bmqcrz01fmb601qkmfk49454dv5m9-autoconf-archive-2023.02.20.tar.xz
       For full logs, run 'nix log /nix/store/jajnmfz72h271v866hzrm52sy8bhlxmx-autoconf-archive-2023.02.20.drv'.
~/C/N/nixpkgs > gnutar-repro-hook +3 -2 [!] ✘
```

For some reason, there's an issue with the `GNUTAR_REPRODUCIBLE` environment variable. If anyone has a clue, let me know.
