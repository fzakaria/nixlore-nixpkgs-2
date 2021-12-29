From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `security.wrappers` pull in c compiler even if it's not needed
Date: Wed, 29 Dec 2021 15:33:54 +0000
Message-ID: <152570.c1002651962@nixpkgs.nixlore.dev>
In-Reply-To: <152570@nixpkgs.nixlore.dev>
References: <152570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152570#issuecomment-1002651962
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kampka, thanks, indeed including  `pkgs.stdenv.cc.cc` and `pkgs.stdenv.cc.libc` looks useless; I can't remember why I've included them, may have been while trying to make `ping` works but the problem was elsewhere and I forgot to remove those.

Currently:
```
# cat /nix/store/jsjdjqwl03qd8kaappgxdvxyf0qzm7yf-apparmor-closure-rules-security.wrappers
r /nix/store/0wdffdzxxk9gzsjpxxz5wryr074gbfyx-security-wrapper,
r /nix/store/0wdffdzxxk9gzsjpxxz5wryr074gbfyx-security-wrapper/etc/**,
r /nix/store/0wdffdzxxk9gzsjpxxz5wryr074gbfyx-security-wrapper/share/**,
mr /nix/store/0wdffdzxxk9gzsjpxxz5wryr074gbfyx-security-wrapper/lib/**.so*,
r /nix/store/0wdffdzxxk9gzsjpxxz5wryr074gbfyx-security-wrapper/lib/**,
r /nix/store/2nkjrh3za68vrw6kf8lxn6nq1dval05v-gcc-10.3.0-lib,
r /nix/store/2nkjrh3za68vrw6kf8lxn6nq1dval05v-gcc-10.3.0-lib/etc/**,
r /nix/store/2nkjrh3za68vrw6kf8lxn6nq1dval05v-gcc-10.3.0-lib/share/**,
mr /nix/store/2nkjrh3za68vrw6kf8lxn6nq1dval05v-gcc-10.3.0-lib/lib/**.so*,
r /nix/store/2nkjrh3za68vrw6kf8lxn6nq1dval05v-gcc-10.3.0-lib/lib/**,
r /nix/store/2zz2l3j07h9bkvdmxhxinj2rcjy3cdh7-zlib-1.2.11,
r /nix/store/2zz2l3j07h9bkvdmxhxinj2rcjy3cdh7-zlib-1.2.11/etc/**,
r /nix/store/2zz2l3j07h9bkvdmxhxinj2rcjy3cdh7-zlib-1.2.11/share/**,
mr /nix/store/2zz2l3j07h9bkvdmxhxinj2rcjy3cdh7-zlib-1.2.11/lib/**.so*,
r /nix/store/2zz2l3j07h9bkvdmxhxinj2rcjy3cdh7-zlib-1.2.11/lib/**,
r /nix/store/563528481rvhc5kxwipjmg6rqrl95mdx-glibc-2.33-56,
r /nix/store/563528481rvhc5kxwipjmg6rqrl95mdx-glibc-2.33-56/etc/**,
r /nix/store/563528481rvhc5kxwipjmg6rqrl95mdx-glibc-2.33-56/share/**,
mr /nix/store/563528481rvhc5kxwipjmg6rqrl95mdx-glibc-2.33-56/lib/**.so*,
r /nix/store/563528481rvhc5kxwipjmg6rqrl95mdx-glibc-2.33-56/lib/**,
r /nix/store/alhk4bwig4mh1qqw0h7y6gkxa64kma84-glibc-2.33-56-dev,
r /nix/store/alhk4bwig4mh1qqw0h7y6gkxa64kma84-glibc-2.33-56-dev/etc/**,
r /nix/store/alhk4bwig4mh1qqw0h7y6gkxa64kma84-glibc-2.33-56-dev/share/**,
mr /nix/store/alhk4bwig4mh1qqw0h7y6gkxa64kma84-glibc-2.33-56-dev/lib/**.so*,
r /nix/store/alhk4bwig4mh1qqw0h7y6gkxa64kma84-glibc-2.33-56-dev/lib/**,
r /nix/store/iyssx2arl8bc40pjimyfxyknj06swjdx-gcc-10.3.0,
r /nix/store/iyssx2arl8bc40pjimyfxyknj06swjdx-gcc-10.3.0/etc/**,
r /nix/store/iyssx2arl8bc40pjimyfxyknj06swjdx-gcc-10.3.0/share/**,
mr /nix/store/iyssx2arl8bc40pjimyfxyknj06swjdx-gcc-10.3.0/lib/**.so*,
r /nix/store/iyssx2arl8bc40pjimyfxyknj06swjdx-gcc-10.3.0/lib/**,
r /nix/store/q6prgn66s4achzrrnvcvyjgnm94c1bn3-glibc-2.33-56-bin,
r /nix/store/q6prgn66s4achzrrnvcvyjgnm94c1bn3-glibc-2.33-56-bin/etc/**,
r /nix/store/q6prgn66s4achzrrnvcvyjgnm94c1bn3-glibc-2.33-56-bin/share/**,
mr /nix/store/q6prgn66s4achzrrnvcvyjgnm94c1bn3-glibc-2.33-56-bin/lib/**.so*,
r /nix/store/q6prgn66s4achzrrnvcvyjgnm94c1bn3-glibc-2.33-56-bin/lib/**,
r /nix/store/qbdsd82q5fyr0v31cvfxda0n0h7jh03g-libunistring-0.9.10,
r /nix/store/qbdsd82q5fyr0v31cvfxda0n0h7jh03g-libunistring-0.9.10/etc/**,
r /nix/store/qbdsd82q5fyr0v31cvfxda0n0h7jh03g-libunistring-0.9.10/share/**,
mr /nix/store/qbdsd82q5fyr0v31cvfxda0n0h7jh03g-libunistring-0.9.10/lib/**.so*,
r /nix/store/qbdsd82q5fyr0v31cvfxda0n0h7jh03g-libunistring-0.9.10/lib/**,
r /nix/store/scz4zbxirykss3hh5iahgl39wk9wpaps-libidn2-2.3.2,
r /nix/store/scz4zbxirykss3hh5iahgl39wk9wpaps-libidn2-2.3.2/etc/**,
r /nix/store/scz4zbxirykss3hh5iahgl39wk9wpaps-libidn2-2.3.2/share/**,
mr /nix/store/scz4zbxirykss3hh5iahgl39wk9wpaps-libidn2-2.3.2/lib/**.so*,
r /nix/store/scz4zbxirykss3hh5iahgl39wk9wpaps-libidn2-2.3.2/lib/**,
r /nix/store/vafyy0lx82py8403bvkaki34i5bpin2n-linux-headers-5.14,
r /nix/store/vafyy0lx82py8403bvkaki34i5bpin2n-linux-headers-5.14/etc/**,
r /nix/store/vafyy0lx82py8403bvkaki34i5bpin2n-linux-headers-5.14/share/**,
mr /nix/store/vafyy0lx82py8403bvkaki34i5bpin2n-linux-headers-5.14/lib/**.so*,
r /nix/store/vafyy0lx82py8403bvkaki34i5bpin2n-linux-headers-5.14/lib/**,
r /nix/store/yx5zifiwsc7zbd54zs7l8i4a6nrrg6wf-wrapper.c,
r /nix/store/yx5zifiwsc7zbd54zs7l8i4a6nrrg6wf-wrapper.c/etc/**,
r /nix/store/yx5zifiwsc7zbd54zs7l8i4a6nrrg6wf-wrapper.c/share/**,
mr /nix/store/yx5zifiwsc7zbd54zs7l8i4a6nrrg6wf-wrapper.c/lib/**.so*,
r /nix/store/yx5zifiwsc7zbd54zs7l8i4a6nrrg6wf-wrapper.c/lib/**,
```

With https://github.com/NixOS/nixpkgs/pull/152594 removing `pkgs.stdenv.cc.cc` and `pkgs.stdenv.cc.libc`:
```
# cat /nix/store/71w5cmwh8mgvmwwjprff73c8szp9il1n-apparmor-closure-rules-security.wrappers
r /nix/store/0wdffdzxxk9gzsjpxxz5wryr074gbfyx-security-wrapper,
r /nix/store/0wdffdzxxk9gzsjpxxz5wryr074gbfyx-security-wrapper/etc/**,
r /nix/store/0wdffdzxxk9gzsjpxxz5wryr074gbfyx-security-wrapper/share/**,
mr /nix/store/0wdffdzxxk9gzsjpxxz5wryr074gbfyx-security-wrapper/lib/**.so*,
r /nix/store/0wdffdzxxk9gzsjpxxz5wryr074gbfyx-security-wrapper/lib/**,
r /nix/store/563528481rvhc5kxwipjmg6rqrl95mdx-glibc-2.33-56,
r /nix/store/563528481rvhc5kxwipjmg6rqrl95mdx-glibc-2.33-56/etc/**,
r /nix/store/563528481rvhc5kxwipjmg6rqrl95mdx-glibc-2.33-56/share/**,
mr /nix/store/563528481rvhc5kxwipjmg6rqrl95mdx-glibc-2.33-56/lib/**.so*,
r /nix/store/563528481rvhc5kxwipjmg6rqrl95mdx-glibc-2.33-56/lib/**,
r /nix/store/qbdsd82q5fyr0v31cvfxda0n0h7jh03g-libunistring-0.9.10,
r /nix/store/qbdsd82q5fyr0v31cvfxda0n0h7jh03g-libunistring-0.9.10/etc/**,
r /nix/store/qbdsd82q5fyr0v31cvfxda0n0h7jh03g-libunistring-0.9.10/share/**,
mr /nix/store/qbdsd82q5fyr0v31cvfxda0n0h7jh03g-libunistring-0.9.10/lib/**.so*,
r /nix/store/qbdsd82q5fyr0v31cvfxda0n0h7jh03g-libunistring-0.9.10/lib/**,
r /nix/store/scz4zbxirykss3hh5iahgl39wk9wpaps-libidn2-2.3.2,
r /nix/store/scz4zbxirykss3hh5iahgl39wk9wpaps-libidn2-2.3.2/etc/**,
r /nix/store/scz4zbxirykss3hh5iahgl39wk9wpaps-libidn2-2.3.2/share/**,
mr /nix/store/scz4zbxirykss3hh5iahgl39wk9wpaps-libidn2-2.3.2/lib/**.so*,
r /nix/store/scz4zbxirykss3hh5iahgl39wk9wpaps-libidn2-2.3.2/lib/**,
r /nix/store/yx5zifiwsc7zbd54zs7l8i4a6nrrg6wf-wrapper.c,
r /nix/store/yx5zifiwsc7zbd54zs7l8i4a6nrrg6wf-wrapper.c/etc/**,
r /nix/store/yx5zifiwsc7zbd54zs7l8i4a6nrrg6wf-wrapper.c/share/**,
mr /nix/store/yx5zifiwsc7zbd54zs7l8i4a6nrrg6wf-wrapper.c/lib/**.so*,
r /nix/store/yx5zifiwsc7zbd54zs7l8i4a6nrrg6wf-wrapper.c/lib/**,
```
