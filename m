From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixd: 1.0.0 -> 1.1.0
Date: Tue, 20 Jun 2023 16:03:54 +0000
Message-ID: <238779.r1488505677@nixpkgs.nixlore.dev>
In-Reply-To: <238779@nixpkgs.nixlore.dev>
References: <238779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238779#pullrequestreview-1488505677
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build fails you probably want to add flex to the inputs.
```
these 2 derivations will be built:
  /nix/store/g39w1lzc1yvmpypvb7k6hqldf6ng1771-source.drv
  /nix/store/wwxf5j6b2n6y7bfbi7dhk3jvagp99pbr-nixd-1.1.0.drv
these 13 paths will be fetched (17.93 MiB download, 186.25 MiB unpacked):
  /nix/store/9dl9q57qi7283rhsxdli56gy002ndw3r-boehm-gc-8.2.2-dev
  /nix/store/bxs5f5brj00hl087zlrgm85i7xxwk69z-boost-1.82.0
  /nix/store/mvxdb33wl69ml2144ksdffzs6aj90gr7-boost-1.82.0-dev
  /nix/store/lm353qz6cvlmlasxpayv04hg0awgh7r3-gtest-1.12.1
  /nix/store/jndg9hp6qvhn5k60jmcxj8mc8dms7in5-gtest-1.12.1-dev
  /nix/store/rgifjnclgzwmv7ykhmdzs7xa6fhlp1as-libbacktrace-unstable-2022-12-16
  /nix/store/ip1y6d8y8b7agfj04yjf8vxs36vxqaa4-lowdown-1.0.2-lib
  /nix/store/4asjr2i4xzc9gncad3w7xdrs34bmg26v-meson-1.1.0
  /nix/store/ld6l8nrsgzz2yc4igdl1j1p9jzz0qcar-nix-2.16.1
  /nix/store/39j3rckh5l1kjgs74xgpqqchsf2dqq3r-nix-2.16.1-dev
  /nix/store/zm00xmq71h1nv3l4flv3kg1yg64q9jdk-nix-2.16.1-man
  /nix/store/7igsav54ghpg4h2vllw2h695mgpx7b6k-nixpkgs-fmt-1.3.0
  /nix/store/b05268ssww9q2kb8z08i7jcqfwhrfnjw-python3.10-lit-15.0.6
copying path '/nix/store/rgifjnclgzwmv7ykhmdzs7xa6fhlp1as-libbacktrace-unstable-2022-12-16' from 'https://cache.nixos.org'...
copying path '/nix/store/zm00xmq71h1nv3l4flv3kg1yg64q9jdk-nix-2.16.1-man' from 'https://cache.nixos.org'...
copying path '/nix/store/4asjr2i4xzc9gncad3w7xdrs34bmg26v-meson-1.1.0' from 'https://cache.nixos.org'...
copying path '/nix/store/7igsav54ghpg4h2vllw2h695mgpx7b6k-nixpkgs-fmt-1.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/b05268ssww9q2kb8z08i7jcqfwhrfnjw-python3.10-lit-15.0.6' from 'https://cache.nixos.org'...
copying path '/nix/store/9dl9q57qi7283rhsxdli56gy002ndw3r-boehm-gc-8.2.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/bxs5f5brj00hl087zlrgm85i7xxwk69z-boost-1.82.0' from 'https://cache.nixos.org'...
copying path '/nix/store/lm353qz6cvlmlasxpayv04hg0awgh7r3-gtest-1.12.1' from 'https://cache.nixos.org'...
copying path '/nix/store/ip1y6d8y8b7agfj04yjf8vxs36vxqaa4-lowdown-1.0.2-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/jndg9hp6qvhn5k60jmcxj8mc8dms7in5-gtest-1.12.1-dev' from 'https://cache.nixos.org'...
building '/nix/store/g39w1lzc1yvmpypvb7k6hqldf6ng1771-source.drv'...
copying path '/nix/store/ld6l8nrsgzz2yc4igdl1j1p9jzz0qcar-nix-2.16.1' from 'https://cache.nixos.org'...
copying path '/nix/store/39j3rckh5l1kjgs74xgpqqchsf2dqq3r-nix-2.16.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/mvxdb33wl69ml2144ksdffzs6aj90gr7-boost-1.82.0-dev' from 'https://cache.nixos.org'...

trying https://github.com/nix-community/nixd/archive/1.1.0.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100 1513k    0 1513k    0     0  2941k      0 --:--:-- --:--:-- --:--:-- 15.1M
unpacking source archive /build/1.1.0.tar.gz
building '/nix/store/wwxf5j6b2n6y7bfbi7dhk3jvagp99pbr-nixd-1.1.0.drv'...
unpacking sources
unpacking source archive /nix/store/xn024694fg0ib0qxd7z7hw4rqas2n1rs-source
source root is source
patching sources
configuring
meson flags: --buildtype=release         --libdir=/nix/store/va23c1w46pg1k9zw9nw2vkqkw13nq0zd-nixd-1.1.0/lib --libexecdir=/nix/store/va23c1w46pg1k9zw9nw2vkqkw13nq0zd-nixd-1.1.0/libexec         --bindir=/nix/store/va23c1w46pg1k9zw9nw2vkqkw13nq0zd-nixd-1.1.0/bin --sbindir=/nix/store/va23c1w46pg1k9zw9nw2vkqkw13nq0zd-nixd-1.1.0/sbin         --includedir=/nix/store/va23c1w46pg1k9zw9nw2vkqkw13nq0zd-nixd-1.1.0/include         --mandir=/nix/store/va23c1w46pg1k9zw9nw2vkqkw13nq0zd-nixd-1.1.0/share/man --infodir=/nix/store/va23c1w46pg1k9zw9nw2vkqkw13nq0zd-nixd-1.1.0/share/info         --localedir=/nix/store/va23c1w46pg1k9zw9nw2vkqkw13nq0zd-nixd-1.1.0/share/locale         -Dauto_features=enabled         -Dwrap_mode=nodownload         --prefix=/nix/store/va23c1w46pg1k9zw9nw2vkqkw13nq0zd-nixd-1.1.0  
The Meson build system
Version: 1.1.0
Source dir: /build/source
Build dir: /build/source/build
Build type: native build
Project name: nixd
Project version: 1.1.0
C compiler for the host machine: gcc (gcc 12.3.0 "gcc (GCC) 12.3.0")
C linker for the host machine: gcc ld.bfd 2.40
C++ compiler for the host machine: g++ (gcc 12.3.0 "g++ (GCC) 12.3.0")
C++ linker for the host machine: g++ ld.bfd 2.40
Host machine cpu family: x86_64
Host machine cpu: x86_64
Program git found: NO
Configuring nixd-config.h using configuration
Found pkg-config: /nix/store/hshdgh469175gqra1jaw1vgl0i9icjdh-pkg-config-wrapper-0.29.2/bin/pkg-config (0.29.2)
Run-time dependency GTest found: YES 1.12.1
Run-time dependency gtest_main found: YES 1.12.1
Did not find CMake 'cmake'
Found CMake: NO
llvm-config found: YES (/nix/store/8q70b24rsnx6k2618w7azxb5f8dbqn6f-llvm-16.0.1-dev/bin/llvm-config) 16.0.1
Run-time dependency LLVM found: YES 16.0.1
Run-time dependency Boost found: YES 1.82.0 (/nix/store/mvxdb33wl69ml2144ksdffzs6aj90gr7-boost-1.82.0-dev)
Library backtrace found: YES
Library nixfetchers found: YES
Run-time dependency nix-expr found: YES 2.16.1
Run-time dependency nix-cmd found: YES 2.16.1
Run-time dependency nix-store found: YES 2.16.1
Run-time dependency nix-main found: YES 2.16.1
Program flex found: NO

lib/nixd/meson.build:3:7: ERROR: Program 'flex' not found or not executable
```
