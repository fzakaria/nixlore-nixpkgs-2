From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bootstrap-tools in libidn2's closure
Date: Wed, 01 Jun 2022 07:26:06 +0000
Message-ID: <175693.c1143213701@nixpkgs.nixlore.dev>
In-Reply-To: <175693@nixpkgs.nixlore.dev>
References: <175693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175693#issuecomment-1143213701
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A bit of debugging:

depgraph (via `$ nix-store --query --graph $(nix-build -A libidn2) | dot -Tsvg > /tmp/depgraph.svg`): 
![depgraph](https://user-images.githubusercontent.com/226650/171346416-b57be050-0765-4f0c-a515-b4fc27ddbb18.svg)

Confirm that `libidn2.bin` is linked against bootstrap glibc:

```
$ nix path-info -rsh $(nix-build -A libidn2.bin) |& fgrep bootstrap
these 2 derivations will be built:
  /nix/store/xvrq6jbjaxs7flgaa9xhw2iyxpwa9rkw-libunistring-1.0.drv
  /nix/store/r50vgyqgwpa5xmhl9f00fq3ysa5cd067-libidn2-2.3.2.drv
/nix/store/i3ibpx67yncp4w4mpkf5pwvjjsd0aqln-bootstrap-tools                      126.5M
/nix/store/39k40hf9z4wr5wac5xbnznza1ym2f8kz-bootstrap-stage0-glibc-bootstrap     608.0
```

We explicitly use bootstrap glibc (via interpreter):

```
$ LANG=C readelf -a /nix/store/v7zppsi2kmj2zzrjr1mjaqvl2p7sv1jh-libidn2-2.3.2-bin/bin/idn2 |& fgrep bootstrap
      [Requesting program interpreter: /nix/store/39k40hf9z4wr5wac5xbnznza1ym2f8kz-bootstrap-stage0-glibc-bootstrap/lib/ld-linux-x86-64.so.2]
 0x000000000000001d (RUNPATH)            Library runpath: [/nix/store/gymz5nlyi567m9rbi6gmqc19glgvldsw-libidn2-2.3.2/lib:/nix/store/7mm9v9csgjhhkrblgv180ns024997sg7-libunistring-1.0/lib:/nix/store/gymz5nlyi567m9rbi6gmqc19glgvldsw-libidn2-2.3.2/lib64:/nix/store/39k40hf9z4wr5wac5xbnznza1ym2f8kz-bootstrap-stage0-glibc-bootstrap/lib:/nix/store/i3ibpx67yncp4w4mpkf5pwvjjsd0aqln-bootstrap-tools/lib]
```

Looking at our [bootstrap steps](https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/linux/default.nix#L251) we carefully thread `libidn2` built at `stage2` through `stage3`, `stage4` and `final` as it's a low level dependency of `glibc`. We carefully mangle references in `$out` output (libraries), but not the `$bin` one.

`netdata` happens to retain `libidn2.bin` reference.
