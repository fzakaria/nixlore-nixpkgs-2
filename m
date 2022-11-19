From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fix splicing in overrideAttrs
Date: Sat, 19 Nov 2022 16:38:23 +0000
Message-ID: <201734.c1320920870@nixpkgs.nixlore.dev>
In-Reply-To: <201734@nixpkgs.nixlore.dev>
References: <201734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201734#issuecomment-1320920870
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > Some overrides still missing
> > > `pkgsCross.aarch64-multiplatform.nix`:
> > 
> > 
> > ```
> > nix-repl> pkgsCross.aarch64-multiplatform.__splicedPackages.nix.boehmgc.configureFlags
> > [ "--enable-cplusplus" "--with-libatomic-ops=none" "--enable-mmap" "--enable-large-config" "--build=x86_64-unknown-linux-gnu" "--host=aarch64-unknown-linux-gnu" ]
> > ```
> > 
> > 
> >     
> >       
> >     
> > 
> >       
> >     
> > 
> >     
> >   
> > which attr are you talking about? they seem to be there
> 
> ```
> # merge base
> $ git checkout dba0c71b6d15e323d4b8235d9474322520938dc8
> $ nix repl .
> nix-repl> pkgsCross.aarch64-multiplatform.nix
> «derivation /nix/store/dwp0b9ncbwp9h1ypxl42pml3y7vilpx4-nix-aarch64-unknown-linux-gnu-2.11.0.drv»
> 
> # this pr
> $ git checkout bc5e0b3dae45d858980cead0cb657a38d1be5e22
> $ nix repl .
> nix-repl> pkgsCross.aarch64-multiplatform.nix                        
> «derivation /nix/store/g8hvw7ckadfs1x7ls62zqb7kp2wh36yl-nix-aarch64-unknown-linux-gnu-2.11.0.drv»
> 
> $ nix-diff /nix/store/dwp0b9ncbwp9h1ypxl42pml3y7vilpx4-nix-aarch64-unknown-linux-gnu-2.11.0.drv /nix/store/g8hvw7ckadfs1x7ls62zqb7kp2wh36yl-nix-aarch64-unknown-linux-gnu-2.11.0.drv
> # nix-diff needs color to be readable.
> # `--enable-large-config` and some aws flags went missing as described
> ```
> 
> So this does appear to be a regression. I don't understand why it doesn't show in attributes.


faster way to diff

```
nix-diff $(nix eval --raw "nixpkgs/$(git merge-base upstream/master HEAD)#pkgsCross.aarch64-multiplatform.nix.drvPath") $(nix eval --raw ".#pkgsCross.aarch64-multiplatform.nix.drvPath")
```

```diff
$ nix-diff $(nix eval --raw "nixpkgs/$(git merge-base upstream/master HEAD)#pkgsCross.aarch64-multiplatform.nix.drvPath") $(nix eval --raw ".#pkgsCross.aarch64-multiplatform.nix.drvPath")
- /nix/store/dwp0b9ncbwp9h1ypxl42pml3y7vilpx4-nix-aarch64-unknown-linux-gnu-2.11.0.drv:{out}
+ /nix/store/g8hvw7ckadfs1x7ls62zqb7kp2wh36yl-nix-aarch64-unknown-linux-gnu-2.11.0.drv:{out}
• The input derivation named `aws-sdk-cpp-aarch64-unknown-linux-gnu-1.9.294` differs
  - /nix/store/g9psns33j4hnjmdaa8002pbzwlg7i8pb-aws-sdk-cpp-aarch64-unknown-linux-gnu-1.9.294.drv:{dev}
  + /nix/store/mb74c8pgfrfh7qrczgnl70h74yxz8jqi-aws-sdk-cpp-aarch64-unknown-linux-gnu-1.9.294.drv:{dev}
  • The environments do not match:
      cmakeFlags=''
      -DBUILD_DEPS=OFF -DCUSTOM_MEMORY_MANAGEMENT=0 -DENABLE_TESTING=OFF -DCURL_HAS_H2=1 -DCURL_HAS_TLS_PROXY=1 -DTARGET_ARCH=LINUX -DBUILD_ONLY=s3;transfer -DCMAKE_SYSTEM_NAME=Linux -DCMAKE_SYSTEM_PROCESSOR=aarch64 -DCMAKE_HOST_SYSTEM_NAME=Linux -DCMAKE_HOST_SYSTEM_PROCESSOR=x86_64
  ''
• The input derivation named `boehm-gc-aarch64-unknown-linux-gnu-8.2.2` differs
  - /nix/store/bpx0il69za0mdgh1wrsm33j10y2pr5jq-boehm-gc-aarch64-unknown-linux-gnu-8.2.2.drv:{dev}
  + /nix/store/nkfnlhw9xak4hvg9yyjfn1hhlqgqhasx-boehm-gc-aarch64-unknown-linux-gnu-8.2.2.drv:{dev}
  • The environments do not match:
      configureFlags=''
      --enable-cplusplus --with-libatomic-ops=none --enable-mmap --enable-large-config --build=x86_64-unknown-linux-gnu --host=aarch64-unknown-linux-gnu
  ''
• Skipping environment comparison
```
