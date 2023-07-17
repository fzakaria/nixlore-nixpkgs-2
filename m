From: "jonathan-conder" <jonathan-conder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stage-final-gcc: Cross-compiled libgcc_s.so.1 retains debug info
Date: Mon, 17 Jul 2023 13:14:16 +0000
Message-ID: <243642.c1638119017@nixpkgs.nixlore.dev>
In-Reply-To: <243642@nixpkgs.nixlore.dev>
References: <243642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243642#issuecomment-1638119017
X-GitHub-Login: jonathan-conder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still think there's something funny going on though. For example:

```console
$ nix path-info -r nixpkgs/45ae0efbbce2aada6d5e8de6ace0c803b08ac9c7#pkgsCross.armv7l-hf-multiplatform.hello | grep glibc
/nix/store/ljc241anx1mis0kygjv40hixbm94phh3-glibc-armv7l-unknown-linux-gnueabihf-2.37-8
$ nix eval --raw nixpkgs/45ae0efbbce2aada6d5e8de6ace0c803b08ac9c7#pkgsCross.armv7l-hf-multiplatform.glibc.out.outPath
/nix/store/v3f8880nzxxv951biarvzv5sf2qz6sdr-glibc-armv7l-unknown-linux-gnueabihf-2.37-8
```

These 2 are very similar. Apart from dependencies having different hashes, the former depends on `stage-static-gcc` while the latter depends on `stage-final-gcc`. Also the latter has some extra code in preConfigure:
```
makeFlags="$makeFlags BUILD_LDFLAGS=-Wl,-rpath,/nix/store/ljc241anx1mis0kygjv40hixbm94phh3-glibc-armv7l-unknown-linux-gnueabihf-2.37-8/lib OBJDUMP=/nix/store/wz2gx2hvc4jrp09d27qga569i1xk2kbg-armv7l-unknown-linux-gnueabihf-binutils-2.40/bin/objdump"
```
To me this really does look like the next step in the bootstrap
