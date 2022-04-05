From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zlib: 1.2.11 -> 1.2.12 (security, CVE-2018-25032)
Date: Tue, 05 Apr 2022 19:03:38 +0000
Message-ID: <166451.c1089200452@nixpkgs.nixlore.dev>
In-Reply-To: <166451@nixpkgs.nixlore.dev>
References: <166451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166451#issuecomment-1089200452
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke support for cross-compiling zlib, causing everything depending on it to break:

```
mindavi@nixos:~/nixpkgs$ nix build .#pkgsCross.aarch64-multiplatform.zlib
mindavi@nixos:~/nixpkgs$ tree result
result
└── share
    └── man
        └── man3
            └── zlib.3.gz

3 directories, 1 file
mindavi@nixos:~/nixpkgs$ nix build .#pkgsCross.aarch64-multiplatform.zlib.dev
mindavi@nixos:~/nixpkgs$ tree result-dev
result-dev
├── include
│   ├── zconf.h
│   └── zlib.h
├── lib
│   └── pkgconfig
│       └── zlib.pc
└── nix-support
    └── propagated-build-inputs

4 directories, 4 files
```

Commit on which I tested this (merge staging-next to master): b4729bad3d1c1c78dbd47634a1efba388c89dbbb

Maybe this section in the log points to something?

```
zlib-aarch64-unknown-linux-gnu> Checking for shared library support...
zlib-aarch64-unknown-linux-gnu> No shared library support; try without defining CC and CFLAGS
zlib-aarch64-unknown-linux-gnu> Building static library libz.a version 1.2.12 with aarch64-unknown-linux-gnu-gcc.
```

(This may well be an upstream issue, but I think it's still valuable to note here)
