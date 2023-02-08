From: "inclyc" <inclyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lld_14 with clang_14 cannot use libstdc++.so.6: cannot open shared object file: No such file or directory
Date: Wed, 08 Feb 2023 16:22:07 +0000
Message-ID: <215260.c1422888996@nixpkgs.nixlore.dev>
In-Reply-To: <215260@nixpkgs.nixlore.dev>
References: <215260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215260#issuecomment-1422888996
X-GitHub-Login: inclyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reduced repro:
```c++
#include <iostream>

int main() {
    std::cout << "Test" << std::endl;
}
```
```console
[user@system:~]$ clang++ -fuse-ld=lld test.cpp -o test
[user@system:~]$ ./test
./test: error while loading shared libraries: libstdc++.so.6: cannot open shared object file: No such file or directory
[user@system:~]$ which lld
/run/current-system/sw/bin/lld
[user@system:~]$ ll `which lld`
lrwxrwxrwx 3 root root 62 Jan  1  1970 /run/current-system/sw/bin/lld -> /nix/store/k1kpcazajfi8k2lkpnf98idxapxdbhf0-lld-14.0.6/bin/lld*
[user@system:~]$ ll `which clang`
lrwxrwxrwx 3 root root 74 Jan  1  1970 /run/current-system/sw/bin/clang -> /nix/store/1bmrs2b76lzzn90zj2zg6049fxii7g3z-clang-wrapper-14.0.6/bin/clang*
```
