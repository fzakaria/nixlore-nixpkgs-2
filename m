From: "SichangHe" <SichangHe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: exa failed to build on macOS; problem probably with unicode-collaction
Date: Fri, 14 Oct 2022 13:33:49 +0000
Message-ID: <193092.c1279017642@nixpkgs.nixlore.dev>
In-Reply-To: <193092@nixpkgs.nixlore.dev>
References: <193092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193092#issuecomment-1279017642
X-GitHub-Login: SichangHe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does not work, even after I clear the cache.
```shell
❯ nix-env -u
❯ nix-build '<nixpkgs>' -A exa
this derivation will be built:
  /nix/store/cij37i59abv46pfmdmvw2f47vzmgd4ib-exa-0.10.1.drv
building '/nix/store/cij37i59abv46pfmdmvw2f47vzmgd4ib-exa-0.10.1.drv'...
unpacking sources
unpacking source archive /nix/store/6daishg6v037xjiv9zcigkhik97vjds7-source
source root is source
Executing cargoSetupPostUnpackHook
unpacking source archive /nix/store/9c24cvbz62f95mif927z595g4aacvz17-exa-0.10.1-vendor.tar.gz
tar: /nix/store/9c24cvbz62f95mif927z595g4aacvz17-exa-0.10.1-vendor.tar.gz: Cannot open: No such file or directory
tar: Error is not recoverable: exiting now
do not know how to unpack source archive /nix/store/9c24cvbz62f95mif927z595g4aacvz17-exa-0.10.1-vendor.tar.gz
error: builder for '/nix/store/cij37i59abv46pfmdmvw2f47vzmgd4ib-exa-0.10.1.drv' failed with exit code 1;
       last 8 log lines:
       > unpacking sources
       > unpacking source archive /nix/store/6daishg6v037xjiv9zcigkhik97vjds7-source
       > source root is source
       > Executing cargoSetupPostUnpackHook
       > unpacking source archive /nix/store/9c24cvbz62f95mif927z595g4aacvz17-exa-0.10.1-vendor.tar.gz
       > tar: /nix/store/9c24cvbz62f95mif927z595g4aacvz17-exa-0.10.1-vendor.tar.gz: Cannot open: No such file or directory
       > tar: Error is not recoverable: exiting now
       > do not know how to unpack source archive /nix/store/9c24cvbz62f95mif927z595g4aacvz17-exa-0.10.1-vendor.tar.gz
       For full logs, run 'nix log /nix/store/cij37i59abv46pfmdmvw2f47vzmgd4ib-exa-0.10.1.drv'.
❯ nix-collect-garbage
…
❯ nix-build '<nixpkgs>' -A exa
this derivation will be built:
  /nix/store/cij37i59abv46pfmdmvw2f47vzmgd4ib-exa-0.10.1.drv
these 27 paths will be fetched (156.59 MiB download, 1032.04 MiB unpacked):
  /nix/store/1509lpgbd4368s8n4i8fk4z9svla0010-findutils-4.9.0
  /nix/store/3caxxz69fgqmzd7l252f3ryqbfz8pcyw-llvm-14.0.6-dev
  /nix/store/40pw3k428xh4161qi7dvccmwl42kr5l2-cargo-install-hook.sh
  /nix/store/4v5rzkqxrhfyr4bhis7b7g8j0fj31292-install-shell-files
  /nix/store/5q7ywmhlpj5w2vmg6wrs0xb2nk9g170p-pandoc-2.17.1.1-data
  /nix/store/6daishg6v037xjiv9zcigkhik97vjds7-source
  /nix/store/7xm8qaajpyh1gnfvw1c98m4rr6v8pc7p-patch-2.7.6
  /nix/store/97paz91lyw44nwicbdc8p10xpizbfk4b-git-minimal-2.37.2
  /nix/store/9k4zlby77crcghhdjk3hva36ld02lc8k-file-5.42
  /nix/store/9wrwbi5x5fc8p079hf4c0j3v8zfcfz56-hook
  /nix/store/cvxw7kda849d053q2p360nzi533n1g8f-pkg-config-0.29.2
  /nix/store/d35bzn09lnbadp0g01s3jsm4y49mgz6y-cargo-1.63.0
  /nix/store/di1axri9yg4i4l44mz260bib3flccx8g-cargo-setup-hook.sh
  /nix/store/dkyb9drlfmyd9annwqhypzm11zndb05i-rustc-1.63.0
  /nix/store/igbzbljw526a4p2n0ava1206y5322668-cargo-build-hook.sh
  /nix/store/igckrvd18mkq4y7230qxjw5v3x9b942j-gnu-config-2021-01-25
  /nix/store/inazg9kgy75k2mq6gw3n3rpkzmq01lvs-diffutils-3.8
  /nix/store/kajhv6222m4cgq27hky03c20jgcbji31-xz-5.2.6-bin
  /nix/store/ncm43bbk3nfwpf7pycgz1cnasnihcmkg-stdenv-darwin
  /nix/store/nsjnkdlx1ahziqifyf0xxkbcrfwk3nyh-nss-cacert-3.80
  /nix/store/p5khya1nlb785bhd3j8ndmh813srl42w-cargo-check-hook.sh
  /nix/store/qrmf40bwfh23m43kprhixvvbvr7z2asf-pkg-config-wrapper-0.29.2
  /nix/store/qx7fv5yc380q366gbhh6d3bz2vfdyknm-adv_cmds-119-locale
  /nix/store/v7zsr3q3bznb7phlc6611p8hdhk06imm-pandoc-2.17.1.1
  /nix/store/vfqi6wdsw47sifqz7zi689ass6kyxvih-gnumake-4.3
  /nix/store/wksbca8c184mkc5rr6h20ya9lvh7p74z-lua-5.3.6
  /nix/store/y9a4xi8r0fbr49f873slm4zd5yav3i4k-ed-1.18
copying path '/nix/store/40pw3k428xh4161qi7dvccmwl42kr5l2-cargo-install-hook.sh' from 'https://cache.nixos.org'...
copying path '/nix/store/qx7fv5yc380q366gbhh6d3bz2vfdyknm-adv_cmds-119-locale' from 'https://cache.nixos.org'...
copying path '/nix/store/inazg9kgy75k2mq6gw3n3rpkzmq01lvs-diffutils-3.8' from 'https://cache.nixos.org'...
copying path '/nix/store/y9a4xi8r0fbr49f873slm4zd5yav3i4k-ed-1.18' from 'https://cache.nixos.org'...
copying path '/nix/store/di1axri9yg4i4l44mz260bib3flccx8g-cargo-setup-hook.sh' from 'https://cache.nixos.org'...
copying path '/nix/store/9k4zlby77crcghhdjk3hva36ld02lc8k-file-5.42' from 'https://cache.nixos.org'...
copying path '/nix/store/1509lpgbd4368s8n4i8fk4z9svla0010-findutils-4.9.0' from 'https://cache.nixos.org'...
copying path '/nix/store/97paz91lyw44nwicbdc8p10xpizbfk4b-git-minimal-2.37.2' from 'https://cache.nixos.org'...
copying path '/nix/store/igckrvd18mkq4y7230qxjw5v3x9b942j-gnu-config-2021-01-25' from 'https://cache.nixos.org'...
copying path '/nix/store/vfqi6wdsw47sifqz7zi689ass6kyxvih-gnumake-4.3' from 'https://cache.nixos.org'...
copying path '/nix/store/9wrwbi5x5fc8p079hf4c0j3v8zfcfz56-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/4v5rzkqxrhfyr4bhis7b7g8j0fj31292-install-shell-files' from 'https://cache.nixos.org'...
copying path '/nix/store/3caxxz69fgqmzd7l252f3ryqbfz8pcyw-llvm-14.0.6-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/wksbca8c184mkc5rr6h20ya9lvh7p74z-lua-5.3.6' from 'https://cache.nixos.org'...
copying path '/nix/store/nsjnkdlx1ahziqifyf0xxkbcrfwk3nyh-nss-cacert-3.80' from 'https://cache.nixos.org'...
copying path '/nix/store/5q7ywmhlpj5w2vmg6wrs0xb2nk9g170p-pandoc-2.17.1.1-data' from 'https://cache.nixos.org'...
copying path '/nix/store/7xm8qaajpyh1gnfvw1c98m4rr6v8pc7p-patch-2.7.6' from 'https://cache.nixos.org'...
copying path '/nix/store/v7zsr3q3bznb7phlc6611p8hdhk06imm-pandoc-2.17.1.1' from 'https://cache.nixos.org'...
copying path '/nix/store/cvxw7kda849d053q2p360nzi533n1g8f-pkg-config-0.29.2' from 'https://cache.nixos.org'...
copying path '/nix/store/dkyb9drlfmyd9annwqhypzm11zndb05i-rustc-1.63.0' from 'https://cache.nixos.org'...
copying path '/nix/store/qrmf40bwfh23m43kprhixvvbvr7z2asf-pkg-config-wrapper-0.29.2' from 'https://cache.nixos.org'...
copying path '/nix/store/d35bzn09lnbadp0g01s3jsm4y49mgz6y-cargo-1.63.0' from 'https://cache.nixos.org'...
copying path '/nix/store/6daishg6v037xjiv9zcigkhik97vjds7-source' from 'https://cache.nixos.org'...
copying path '/nix/store/igbzbljw526a4p2n0ava1206y5322668-cargo-build-hook.sh' from 'https://cache.nixos.org'...
copying path '/nix/store/p5khya1nlb785bhd3j8ndmh813srl42w-cargo-check-hook.sh' from 'https://cache.nixos.org'...
copying path '/nix/store/kajhv6222m4cgq27hky03c20jgcbji31-xz-5.2.6-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/ncm43bbk3nfwpf7pycgz1cnasnihcmkg-stdenv-darwin' from 'https://cache.nixos.org'...
building '/nix/store/cij37i59abv46pfmdmvw2f47vzmgd4ib-exa-0.10.1.drv'...
unpacking sources
unpacking source archive /nix/store/6daishg6v037xjiv9zcigkhik97vjds7-source
source root is source
Executing cargoSetupPostUnpackHook
unpacking source archive /nix/store/9c24cvbz62f95mif927z595g4aacvz17-exa-0.10.1-vendor.tar.gz
tar: /nix/store/9c24cvbz62f95mif927z595g4aacvz17-exa-0.10.1-vendor.tar.gz: Cannot open: No such file or directory
tar: Error is not recoverable: exiting now
do not know how to unpack source archive /nix/store/9c24cvbz62f95mif927z595g4aacvz17-exa-0.10.1-vendor.tar.gz
error: builder for '/nix/store/cij37i59abv46pfmdmvw2f47vzmgd4ib-exa-0.10.1.drv' failed with exit code 1;
       last 8 log lines:
       > unpacking sources
       > unpacking source archive /nix/store/6daishg6v037xjiv9zcigkhik97vjds7-source
       > source root is source
       > Executing cargoSetupPostUnpackHook
       > unpacking source archive /nix/store/9c24cvbz62f95mif927z595g4aacvz17-exa-0.10.1-vendor.tar.gz
       > tar: /nix/store/9c24cvbz62f95mif927z595g4aacvz17-exa-0.10.1-vendor.tar.gz: Cannot open: No such file or directory
       > tar: Error is not recoverable: exiting now
       > do not know how to unpack source archive /nix/store/9c24cvbz62f95mif927z595g4aacvz17-exa-0.10.1-vendor.tar.gz
       For full logs, run 'nix log /nix/store/cij37i59abv46pfmdmvw2f47vzmgd4ib-exa-0.10.1.drv'.
```
