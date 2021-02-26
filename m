From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_11.openmp: make it compile on aarch64-darwin
Date: Fri, 26 Feb 2021 19:25:23 +0000
Message-ID: <114487.c786846914@nixpkgs.nixlore.dev>
In-Reply-To: <114487@nixpkgs.nixlore.dev>
References: <114487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114487#issuecomment-786846914
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Relevant output for posterity:

```
$ nix-env --file . --install --attr llvmPackages_11.openmp
installing 'openmp-11.1.0'
these derivations will be built:
  /nix/store/b0j7xsjygglbx284vw9ikgpi8hys65is-7b5254223acbf2ef9cd278070c5a84ab278d7e5f.patch.drv
  /nix/store/m24iv1k67nfyawvib9dw15n2v5m2z1zy-openmp-11.1.0.drv
these paths will be fetched (224.94 MiB download, 1142.24 MiB unpacked):
  /nix/store/012d0vks6cgkr5wqs97np7y77cdsbgll-curl-7.74.0-dev
  /nix/store/01h5xpimpqapvjbgp989xgvbcmpbg7x5-perl-5.32.1
  /nix/store/06cbnm42k7cc1qncxikzhi3iqwlb1zpz-nghttp2-1.41.0-dev

...

building '/nix/store/b0j7xsjygglbx284vw9ikgpi8hys65is-7b5254223acbf2ef9cd278070c5a84ab278d7e5f.patch.drv'...

trying https://github.com/llvm/llvm-project/commit/7b5254223acbf2ef9cd278070c5a84ab278d7e5f.patch
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  1332  100  1332    0     0   4774      0 --:--:-- --:--:-- --:--:--  4757
copying path '/nix/store/n63cxjv3wylh1094x52gyk4flsnh0n2b-libarchive-3.5.1-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/cay94li1m7s8qiigvp6h30l2gf89ys49-cctools-binutils-darwin-949.0.1' from 'https://cache.nixos.org'...
copying path '/nix/store/599010kvwzh4br4mn7nvzg10zh9ycsqi-cmake-3.19.4' from 'https://cache.nixos.org'...
copying path '/nix/store/5kibw14bhhimyikrkh13kxqbc2bbi31l-cctools-binutils-darwin-wrapper-949.0.1' from 'https://cache.nixos.org'...
copying path '/nix/store/8i0yaj3r82kqcdbr453wzzijnszxg4gx-clang-wrapper-7.1.0' from 'https://cache.nixos.org'...
copying path '/nix/store/vbr7ll48szf0cwirl9m0l8dcwl8nqa20-stdenv-darwin' from 'https://cache.nixos.org'...
building '/nix/store/m24iv1k67nfyawvib9dw15n2v5m2z1zy-openmp-11.1.0.drv'...
unpacking sources
unpacking source archive /nix/store/khcnbxd0js8nxcqsmxfzs449vywraihl-openmp-11.1.0.src.tar.xz
source root is openmp-11.1.0.src
setting SOURCE_DATE_EPOCH to timestamp 1612389070 of file openmp-11.1.0.src/www/menu.css
patching sources
applying patch /nix/store/8bcq0qgs216nidswrc5zixl49p04z6yf-7b5254223acbf2ef9cd278070c5a84ab278d7e5f.patch
patching file runtime/src/z_Linux_asm.S
Hunk #1 succeeded at 1746 (offset 5 lines).
configuring
fixing cmake files...
```
