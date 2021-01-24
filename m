From: "lxea" <lxea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Fishnet
Date: Sun, 24 Jan 2021 12:06:00 +0000
Message-ID: <110678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110678
X-GitHub-Login: lxea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**
"Distributed Stockfish analysis for lichess.org

**Metadata**

* homepage URL: lichess.org
* source URL: https://github.com/niklasf/fishnet
* license: gpl3
* platforms: linux, darwin, windows

I made an attempt to package it below, however it depends on its own version of stockfish which when it tries to execute it it gets a `file not found error` when trying to load `libstdc++.so.6` so I'm not sure how to resolve that. 
ldd output: 

```
$ ldd /tmp/fishnet-aNOtb9/stockfish-x86-64-avx2 
        linux-vdso.so.1 (0x00007fff65c69000)
        libpthread.so.0 => /nix/store/33idnvrkvfgd5lsx2pwgwwi955adl6sk-glibc-2.31/lib/libpthread.so.0 (0x00007f1928eaf000)
        libstdc++.so.6 => not found
        libm.so.6 => /nix/store/33idnvrkvfgd5lsx2pwgwwi955adl6sk-glibc-2.31/lib/libm.so.6 (0x00007f1928d6e000)
        libgcc_s.so.1 => /nix/store/33idnvrkvfgd5lsx2pwgwwi955adl6sk-glibc-2.31/lib/libgcc_s.so.1 (0x00007f1928d54000)
        libc.so.6 => /nix/store/33idnvrkvfgd5lsx2pwgwwi955adl6sk-glibc-2.31/lib/libc.so.6 (0x00007f1928b95000)
        /lib64/ld-linux-x86-64.so.2 => /nix/store/33idnvrkvfgd5lsx2pwgwwi955adl6sk-glibc-2.31/lib64/ld-linux-x86-64.so.2 (0x00007f1928ed2000)
```

```
{ lib, stdenv, rustPlatform, fetchgit }:

rustPlatform.buildRustPackage rec {
  pname = "fishnet";
  version = "2.2.2";

  src = fetchgit {
    url = "https://github.com/niklasf/${pname}";
    rev = "v${version}";
    deepClone = true;
    sha256 = "1w94vdgkhmzpjbrjhg5x8mwlr91j9pq4ww119b9alzx4yd4fwcjc";
  };

  cargoSha256 = "03r25ms3xysdh1ydb8x5c6va7xd3phkykym1kr9sa1vc8l6qvk48";

  meta = with lib; {
    description = "Distributed Stockfish analysis for lichess.org";
    homepage = "https://github.com/niklasf/fishnet";
    license = licenses.gpl3;
   };
}
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/110678
