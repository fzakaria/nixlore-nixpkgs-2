From: "leifhelm" <leifhelm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bintools-wrapper: eliminate build references when cross-compiling
Date: Fri, 04 Aug 2023 17:26:25 +0000
Message-ID: <173952.c1665952493@nixpkgs.nixlore.dev>
In-Reply-To: <173952@nixpkgs.nixlore.dev>
References: <173952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173952#issuecomment-1665952493
X-GitHub-Login: leifhelm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After adding 
```
    shell = runtimeShell;
    buildPackages = pkgs;
```
to `wrapCCWith` as well, `nix path-info -r .#pkgsCross.riscv64.gcc` lists only riscv64 packages.
```
/nix/store/372zfza5hk7zhwiyjky382zv15y42cgw-riscv64-unknown-linux-gnu-stage-static-gcc-12.3.0-libgcc
/nix/store/q5v876nk37wxryqwkbp7a4pi3swgp1kq-glibc-riscv64-unknown-linux-gnu-2.37-8
/nix/store/zrjx5jdyj382cqy0xr98bwdc6s2k0hh5-zlib-riscv64-unknown-linux-gnu-1.2.13
/nix/store/19gsi9r8r2qznv2s909f77r0ammv9hwg-binutils-riscv64-unknown-linux-gnu-2.40-lib
/nix/store/243qy2cc408hbhzgl2d03wcrr5ydzxsv-pcre2-riscv64-unknown-linux-gnu-10.42
/nix/store/5d10w6w90k0kkz7cs94zn6sprkwlf81i-linux-headers-6.4
/nix/store/628wlhmn912wp9ssl8827mnidyhls15k-glibc-riscv64-unknown-linux-gnu-2.37-8-bin
/nix/store/6vpbh764zwa41sv69ih0dl2ln1zjz6qb-glibc-riscv64-unknown-linux-gnu-2.37-8-dev
/nix/store/yv5y6x78vkwj8iarfdadqwj280nyx3ci-riscv64-unknown-linux-gnu-stage-final-gcc-12.3.0-libgcc
/nix/store/cw2x43p6qr0a1m6jy3l6vd9v07zl3d4x-riscv64-unknown-linux-gnu-stage-final-gcc-12.3.0-lib
/nix/store/9zmm4qw8jls9b0xmz31x1dnfrh3xb0jy-gmp-with-cxx-riscv64-unknown-linux-gnu-6.2.1
/nix/store/ib8rbz77wp7q29qb66cp5xmw1fsxd123-isl-riscv64-unknown-linux-gnu-0.20
/nix/store/v4cb7pk25qc3wfrsdqvi4m290yyspz7h-mpfr-riscv64-unknown-linux-gnu-4.2.0
/nix/store/ijc0s193yr6dspzd1b5gp2ix862xxffi-libmpc-riscv64-unknown-linux-gnu-1.3.1
/nix/store/879knymhp35xd1l7x7nw08rawmygspcb-gcc-riscv64-unknown-linux-gnu-12.3.0-libgcc
/nix/store/r2wp6szfjqr9bfz2j7lgp7kny4avj48k-gcc-riscv64-unknown-linux-gnu-12.3.0-lib
/nix/store/7k9mg81z8jd28q5r6w3k0zmsgjz59kq0-gcc-riscv64-unknown-linux-gnu-12.3.0
/nix/store/qcs9wc8ncrdmn1kpa6f9z69a74zr2303-gcc-riscv64-unknown-linux-gnu-12.3.0-man
/nix/store/9qdvszlfyd9d6pg3w3k4xskmvz54yxgi-gcc-wrapper-12.3.0-man
/nix/store/kabjm6bgbg20bjp75p16zqy8laggl141-gnugrep-riscv64-unknown-linux-gnu-3.11
/nix/store/q93y53hhh2rrn5kw8m1aq0dnv066cvhc-binutils-riscv64-unknown-linux-gnu-2.40
/nix/store/n6vnp7381idsaki1hym1mmq6d67mg8bb-attr-riscv64-unknown-linux-gnu-2.5.1
/nix/store/hq8rh39fgxya8aypdhlpm8g62xasks82-acl-riscv64-unknown-linux-gnu-2.3.1
/nix/store/ssgsrr7yb9salalx0hw4f5rfw5dypnvx-coreutils-riscv64-unknown-linux-gnu-9.3
/nix/store/v84ifs4qqa32xw7y0vfdmw6fccfr2pr9-bash-5.2-p15-riscv64-unknown-linux-gnu
/nix/store/x6wr3wskk10vv5m1pmf9q0szxhgvsmdf-expand-response-params-riscv64-unknown-linux-gnu
/nix/store/rc5hkf5axsfgmqwwy8is532v8srwnx90-binutils-wrapper-2.40
/nix/store/cbq45bn0csibjx97fzdkrjsarl254jlj-gcc-wrapper-12.3.0
```
