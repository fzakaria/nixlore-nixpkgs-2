From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glibc: 2.34-115 -> 2.35-30
Date: Sun, 08 May 2022 18:15:22 +0000
Message-ID: <165979.c1120463927@nixpkgs.nixlore.dev>
In-Reply-To: <165979@nixpkgs.nixlore.dev>
References: <165979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165979#issuecomment-1120463927
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please add
```
disallowedReferences = lib.optional (stdenv.cc.libc != null) stdenv.cc.libc;
```

this new `glibc` refers to bootstrap's `glibc` increasing closure size

it may need
```
      patchelf --set-interpreter $(readlink -f $bin/bin/ld.so)  $bin/bin/ldconfig
      patchelf --set-interpreter $(readlink -f $bin/bin/ld.so)  $bin/bin/sln
```
in `postInstall` to fix (but I tested vanilla `2.35`,  `2.35-30` might have it fixed; anyway, `disallowedReferences` would be good to avoid future regression)
