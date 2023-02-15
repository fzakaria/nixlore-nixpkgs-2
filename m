From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenvAdapters: add useMoldLinker
Date: Wed, 15 Feb 2023 19:47:46 +0000
Message-ID: <216383.c1431929572@nixpkgs.nixlore.dev>
In-Reply-To: <216383@nixpkgs.nixlore.dev>
References: <216383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216383#issuecomment-1431929572
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

binutils works
```
$ nix build ".#binutils"
$ ls ./result/bin/ld*
./result/bin/ld*  ./result/bin/ld.bfd*  ./result/bin/ld.gold*

$ nix build "nixpkgs#binutils"
$ ls ./result/bin/ld*
./result/bin/ld*  ./result/bin/ld.bfd* ./result/bin/ld.gold*

$ ./result/bin/ld
/nix/store/sc0h1nnb9rxbiknq692dq9n3wwsrhbbl-binutils-2.40/bin/ld: no input files
$ ./result/bin/ld.bfd
/nix/store/sc0h1nnb9rxbiknq692dq9n3wwsrhbbl-binutils-2.40/bin/ld.bfd: no input files
$ ./result/bin/ld.gold
/nix/store/sc0h1nnb9rxbiknq692dq9n3wwsrhbbl-binutils-2.40/bin/ld.gold: fatal error: no input files
```


bin/ld in wrapped mold fails
```
$ nix build --impure --expr "with import ./. {}; wrapBintoolsWith { bintools = mold; }"
$ ls ./result/bin
ld*  ld.mold*
$ ./result/bin/ld.mold
mold: fatal: -m option is missing
$ ./result/bin/ld
./result/bin/ld: line 254: /nix/store/nkxfnbmkpv53y7fibkxq4c9aq21ik606-mold-1.10.1/bin/ld: No such file or directory
```

https://github.com/NixOS/nixpkgs/blob/63b5955814db30d2e2ff7157aaa5665b502ed2f4/pkgs/build-support/bintools-wrapper/default.nix#L186
