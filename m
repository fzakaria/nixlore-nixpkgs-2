From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Program not found in $out/bin with generic builder
Date: Thu, 30 Jun 2022 08:20:01 +0000
Message-ID: <179684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179684
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Take a sample derivation building from binaries that sets `setSourceRoot`, such as: https://gist.github.com/ereslibre/bca26626cb93232bd10d683b79df6a6f

### Build log
```
this derivation will be built:
  /nix/store/p4msfswsnsf4jw716ryj0v7rml3g05vq-fastly-3.1.0.drv
building '/nix/store/p4msfswsnsf4jw716ryj0v7rml3g05vq-fastly-3.1.0.drv'...
unpacking sources
unpacking source archive /nix/store/skcihaqi4x8m3vm5lz60dmf6y5vfmbmr-fastly_v3.1.0_linux-amd64.tar.gz
source root is /build
setting SOURCE_DATE_EPOCH to timestamp 1656077662 of file /build/fastly
patching sources
configuring
no configure script, doing nothing
building
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/vfdw2l2cdsqm72x67pckp1lbck9xbcg0-fastly-3.1.0
shrinking /nix/store/vfdw2l2cdsqm72x67pckp1lbck9xbcg0-fastly-3.1.0/bin/fastly
strip is /nix/store/aq67a6bzcjyh6rcjj78miirqjl9rav72-gcc-wrapper-11.3.0/bin/strip
stripping (with command strip and flags -S) in /nix/store/vfdw2l2cdsqm72x67pckp1lbck9xbcg0-fastly-3.1.0/bin
patching script interpreter paths in /nix/store/vfdw2l2cdsqm72x67pckp1lbck9xbcg0-fastly-3.1.0
checking for references to /build/ in /nix/store/vfdw2l2cdsqm72x67pckp1lbck9xbcg0-fastly-3.1.0...
running install tests
/nix/store/s3lywc6f8xd9b4vdakp03mqlw1iknay5-stdenv-linux/setup: line 1390: /nix/store/vfdw2l2cdsqm72x67pckp1lbck9xbcg0-fastly-3.1.0/bin/fastly: No such file or directory
error: builder for '/nix/store/p4msfswsnsf4jw716ryj0v7rml3g05vq-fastly-3.1.0.drv' failed with exit code 127
```
But the file exists:
```
❯ tree /nix/store/vfdw2l2cdsqm72x67pckp1lbck9xbcg0-fastly-3.1.0
/nix/store/vfdw2l2cdsqm72x67pckp1lbck9xbcg0-fastly-3.1.0
└── bin
    └── fastly
❯ file /nix/store/vfdw2l2cdsqm72x67pckp1lbck9xbcg0-fastly-3.1.0/bin/fastly
/nix/store/vfdw2l2cdsqm72x67pckp1lbck9xbcg0-fastly-3.1.0/bin/fastly: ELF 64-bit LSB executable, x86-64, version 1 (SYSV), dynamically linked, interpreter /lib64/ld-linux-x86-64.so.2, Go BuildID=x6Wc1kX5TIsEJakQgio7/f7kC3DP8fS8xh2v6YP3b/rk4rDkJZdB79qfpTHCo9/ubw6IWt4npfqK7Hbco1M, stripped
```
### Additional context

This happened while contributing the `fastly` derivation to nixpkgs. The strategy later changed, building it from source, but the problem of being able to execute `$out/bin/fastly` in the `installPhase` and `postInstall` still happen with the binary strategy and the generic builder.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.18.6-100.fc35.x86_64, Fedora Linux, 35 (Server Edition)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.6.0`
 - channels(ereslibre): `"nixpkgs"`
 - nixpkgs: `/home/ereslibre/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/179684
