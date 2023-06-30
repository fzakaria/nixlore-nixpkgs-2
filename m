From: "centromere" <centromere@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zcash: 5.4.2 -> 5.7.0
Date: Fri, 30 Jun 2023 23:03:03 +0000
Message-ID: <229810.rc1248330857@nixpkgs.nixlore.dev>
In-Reply-To: <229810.rc1246671584@nixpkgs.nixlore.dev>
References: <229810@nixpkgs.nixlore.dev> <229810.rc1246671584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229810#discussion_r1248330857
X-GitHub-Login: centromere
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/zcash/default.nix b/pkgs/applications/blockchains/zcash/default.nix
> @@ -49,15 +113,19 @@ rustPlatform.buildRustPackage.override { inherit stdenv; } rec {
> [...]
>  
> -  CXXFLAGS = [
> -    "-I${lib.getDev utf8cpp}/include/utf8cpp"
> -    "-I${lib.getDev cxx-rs}/include"
> -  ];
> +  preConfigure = ''
> +    export CFLAGS="-pipe -O3 -Wno-unknown-warning-option"
> +    export CXXFLAGS="-pipe -O3 -Wno-unknown-warning-option -I${lib.getDev utf8cpp}/include/utf8cpp -I${lib.getDev cxx-rs}/include"

I ran in to issues:
```
configureFlags = [
...
    "\"CFLAGS=-pipe -O3 -Wno-unknown-warning-option\""
    "\"CXXFLAGS=-pipe -O3 -Wno-unknown-warning-option -I${lib.getDev utf8cpp}/include/utf8cpp -I${lib.getDev cxx-rs}/include\""

];
```

```
       > ./configure
       > ./src/univalue/configure
       > ./src/secp256k1/configure
       > configure flags: --disable-dependency-tracking --prefix=/nix/store/m147r0qyas0w4wqslnvb9rwl1qgcvzxg-zcash-5.6.1 --disable-tests --disable-bench --with-boost-libdir=/nix/store/y7vnhpxnpdj8jjwyv4vvqmv9gir6mdjj-boost-1.82.0/lib RUST_TARGET=x86_64-unknown-linux-gnu \"CFLAGS=-pipe -O3 -Wno-unknown-warning-option\" \"CXXFLAGS=-pipe -O3 -Wno-unknown-warning-option -I/nix/store/qlyjqqsxx86hvc4249c9wd1i0bcmdk00-utf8cpp-3.2.3/include/utf8cpp -I/nix/store/mbk1rdfp04q723h58hlc6qbpgn0d2p1y-cxx-rs-1.0.94-dev/include\" RUST_VENDORED_SOURCES=/tmp/nix-build-zcash-5.6.1.drv-0/cargo-vendor-dir
       > configure: error: invalid variable name: `"CFLAGS'
```
