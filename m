From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bzip2: 1.0.6 -> 1.0.8
Date: Sat, 29 Aug 2020 12:57:42 +0000
Message-ID: <94969.c683286923@nixpkgs.nixlore.dev>
In-Reply-To: <94969@nixpkgs.nixlore.dev>
References: <94969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94969#issuecomment-683286923
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin `nix-build . -A bzip2`:

```
…
cc -shared -Wl,-install_name -Wl,libbz2.so.1.0 -o libbz2.so.1.0.8 blocksort.o huffman.o crctable.o randtable.o compress.o decompress.o bzlib.o
cc -fpic -fPIC -Wall -Winline -O2 -g -D_FILE_OFFSET_BITS=64 -o bzip2-shared bzip2.c libbz2.so.1.0.8
rm -f libbz2.so.1.0
ln -s libbz2.so.1.0.8 libbz2.so.1.0
installing
install flags: SHELL=/nix/store/2ws9cmamvr7xyvdg4d2nnd1bmr1zjrrq-bootstrap-tools/bin/bash pkgconfigdir=/nix/store/yb73khzfnrh9wdqjm0bgp3zfr6l9ymg6-bzip2-1.0.8-dev/lib/pkgconfig m4datadir=/nix/store/yb73khzfnrh9wdqjm0bgp3zfr6l9ymg6-bzip2-1.0.8-dev/share/aclocal aclocaldir=/nix/store/yb73khzfnrh9wdqjm0bgp3zfr6l9ymg6-bzip2-1.0.8-dev/share/aclocal PREFIX=\$\(out\) install
rm -f libbz2.a
ar cq libbz2.a blocksort.o huffman.o crctable.o randtable.o compress.o decompress.o bzlib.o
ranlib libbz2.a
gcc -Wall -Winline -O2 -g -D_FILE_OFFSET_BITS=64  -o bzip2 bzip2.o -L. -lbz2
/nix/store/2ws9cmamvr7xyvdg4d2nnd1bmr1zjrrq-bootstrap-tools/bin/bash: gcc: command not found
make: *** [Makefile:41: bzip2] Error 127
builder for '/nix/store/bfai3z8h29xa7yz2ngnqsadw7k0wmg9k-bzip2-1.0.8.drv' failed with exit code 2
cannot build derivation '/nix/store/m56wsp2pcyyii7ba5hr2y4ajbrif2csb-python3-minimal-3.8.5.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/yjid7jzqzdf8n9mxyhkfikmi8yx82fjk-libxml2-2.9.10.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/f6rhbw2hiwr223j7yz7x4y4g44ywn7s4-swift-corefoundation.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/k0pdppwa87bdvdfgqs5dq68ymp6z3kj3-xnu-osx-10.12.6.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/7mna8akc4b0454xijafv48zywnzf90mq-Libsystem-osx-10.12.6.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/2vk5km8dgivvq97mijijwqi6zffjx636-bootstrap-stage2-stdenv-darwin.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ns9klpm7vgd0nv9a9djlphbfa7bv593w-bootstrap-stage2-stdenv-darwin.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/d76vzpsb1rnvjlyhdy7izmrmqg3w2san-bootstrap-stage3-stdenv-darwin.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/09l7lp8bqc3xq7smjv59h0nx16i4yzn6-bzip2-1.0.8.drv': 1 dependencies couldn't be built
error: build of '/nix/store/09l7lp8bqc3xq7smjv59h0nx16i4yzn6-bzip2-1.0.8.drv' failed
```
