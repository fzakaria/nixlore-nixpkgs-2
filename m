From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsCross.riscv*.buildPackages.clang_10+ will fail to build due to passing a Clang-specific option to gcc
Date: Wed, 25 Aug 2021 21:34:32 +0000
Message-ID: <135628.c905891976@nixpkgs.nixlore.dev>
In-Reply-To: <135628@nixpkgs.nixlore.dev>
References: <135628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135628#issuecomment-905891976
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure about the variables but I do have a resource-root dir. On current nixpkgs-unstable (503209808cd613daed238e21e7a18ffcbeacebe3) with the above patch:
```
> nix-build . -A pkgsCross.riscv32-embedded.buildPackages.clang_11                                           
/nix/store/548ksqlk6rz0yfvvv3171qv1zvpwr7sk-riscv32-none-elf-clang-wrapper-11.1.0
> ll result/resource-root/                                                                                   
total 2
lrwxrwxrwx 1 root root 85 Dec 31  1969 include -> /nix/store/4b09v8ymd37jgdh8sxj5p3pc7hzldjiy-clang-11.1.0-lib/lib/clang/11.1.0/include
lrwxrwxrwx 1 root root 88 Dec 31  1969 lib -> /nix/store/0i2g7r0k1gk9zpxlsrw8jpnzc34wfjmc-compiler-rt-libc-riscv32-none-elf-11.1.0/lib
lrwxrwxrwx 1 root root 90 Dec 31  1969 share -> /nix/store/0i2g7r0k1gk9zpxlsrw8jpnzc34wfjmc-compiler-rt-libc-riscv32-none-elf-11.1.0/share
```
