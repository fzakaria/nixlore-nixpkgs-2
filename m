From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clamav: 1.1.0 -> 1.2.0
Date: Sat, 02 Sep 2023 19:10:53 +0000
Message-ID: <252309.c1703915619@nixpkgs.nixlore.dev>
In-Reply-To: <252309@nixpkgs.nixlore.dev>
References: <252309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252309#issuecomment-1703915619
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build failing for me on macos 10.15:

```
In file included from /tmp/nix-build-clamav-1.2.0.drv-0/clamav-1.2.0/libclamav/cache.c:34:
/nix/store/sq9w5y029sl08x2v7f42qldz5yvjarap-Libsystem-1238.60.2/include/math.h:163:58: error: expected ')'
        static __inline__  int __inline_isfinitef       (float      ) __MATH_H_ALWAYS_INLINE__;
                                                                      ^
/nix/store/sq9w5y029sl08x2v7f42qldz5yvjarap-Libsystem-1238.60.2/include/math.h:67:55: note: expanded from macro '__MATH_H_ALWAYS_INLINE__'
    #define __MATH_H_ALWAYS_INLINE__            __attribute__ ((always_inline))
                                                                ^
/tmp/nix-build-clamav-1.2.0.drv-0/clamav-1.2.0/libclamav/others.h:876:30: note: expanded from macro 'always_inline'
#define always_inline inline __attribute__((always_inline))
                             ^

```
