From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsStatic.xxx with Rust requires to recompile rustc
Date: Fri, 15 Sep 2023 00:02:17 +0000
Message-ID: <207435.c1720304196@nixpkgs.nixlore.dev>
In-Reply-To: <207435@nixpkgs.nixlore.dev>
References: <207435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207435#issuecomment-1720304196
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This does not appear to be fixed by #176694, even after its merge:
```
$ curl -L https://channels.nixos.org/nixpkgs-unstable/git-revision
1697b7d480449b01111e352021f46e5879e47643

$ nix-build channel:nixpkgs-unstable -A bandwhich
this path will be fetched (1.07 MiB download, 4.14 MiB unpacked):
  /nix/store/x35bjv92vj9q7fcb742fgmhqdbln93na-bandwhich-0.20.0
copying path '/nix/store/x35bjv92vj9q7fcb742fgmhqdbln93na-bandwhich-0.20.0' from 'https://cache.nixos.org'...
/nix/store/x35bjv92vj9q7fcb742fgmhqdbln93na-bandwhich-0.20.0

$ nix-build channel:nixpkgs-unstable -A pkgsStatic.bandwhich
these 6 derivations will be built:
  /nix/store/8md7bqsyxi508advdpn0dv5img29ghmd-x86_64-unknown-linux-musl-rustc-1.72.0.drv
  /nix/store/mp0sjq483ikrs8z73i39j4pn2jh320bz-x86_64-unknown-linux-musl-cargo-1.72.0.drv
  /nix/store/2dydbpld31wz2c5av83wyap6mpniaqwx-cargo-check-hook.sh.drv
  /nix/store/5pbkliy0whw2gwz6swq784i4ydpds2ca-cargo-build-hook.sh.drv
  /nix/store/bcjzlxis4ccrzagahqqmz2rxlvr4528d-auditable-x86_64-unknown-linux-musl-cargo-1.72.0.drv
  /nix/store/jm788j83hijgj38an339frk154fhrxwx-bandwhich-static-x86_64-unknown-linux-musl-0.20.0.drv
```

Even though `bandwhich` is cached in the normal package set, building `pkgsStatic.bandwhich` requires building rustc and cargo.
