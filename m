From: "nixdrin" <nixdrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jetbrains: avoid LD_LIBRARY_PATH leaks
Date: Fri, 29 Sep 2023 13:13:12 +0000
Message-ID: <257890.c1740878516@nixpkgs.nixlore.dev>
In-Reply-To: <257890@nixpkgs.nixlore.dev>
References: <257890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257890#issuecomment-1740878516
X-GitHub-Login: nixdrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LoveIsGrief Thanks! You need to run something that conflicts with the libraries that are put into the LD_LIBRARY_PATH (`stdenv.cc.cc.lib libsecret e2fsprogs libnotify udev`). This happens mainly when using packages that are from a much older (or much newer) branch.

For example when I try to run clang from nixos-23.05 inside the CLion terminal it works:

```
$ nix run nixpkgs/nixos-23.05#clang -- -v
clang version 11.1.0
Target: x86_64-unknown-linux-gnu
Thread model: posix
InstalledDir: /nix/store/1xga93m9zknb33f2knvykhf09y5994m1-clang-11.1.0/bin
```

but the clang from nixos-22.11 doesn't:

```
$ nix run nixpkgs/nixos-22.11#clang -- -v
/nix/store/8j5j1imf5q913mm0f5yn34nbvr16m1dc-clang-11.1.0/bin/clang: /nix/store/vnwdak3n1w2jjil119j65k8mw1z23p84-glibc-2.35-224/lib/libc.so.6: version `GLIBC_2.36' not found (required by /nix/store/xq05361kqwzcdamcsxr4gzg8ksxrb8sg-gcc-12.3.0-lib/lib/libstdc++.so.6)
```

With the changes in this PR both should work:

```
$ nix run nixpkgs/nixos-22.11#clang -- -v
clang version 11.1.0
Target: x86_64-unknown-linux-gnu
Thread model: posix
InstalledDir: /nix/store/8j5j1imf5q913mm0f5yn34nbvr16m1dc-clang-11.1.0/bin
```

There are probably many other examples that are similarly affected, but it varies a lot of course.
