From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Have IOSurface depend on Libsystem rather than XPC
Date: Fri, 15 Apr 2022 06:45:02 +0000
Message-ID: <163052.c1099897560@nixpkgs.nixlore.dev>
In-Reply-To: <163052@nixpkgs.nixlore.dev>
References: <163052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163052#issuecomment-1099897560
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue is blocking me, so I started to investigate it, but I need some help.

With PR #161561 applied, I can reproduce the `xcbuild` build error. By adding some debugging print statements, we can observe that the arguments to `clang++` include:

```
-isystem /nix/store/czzxpxnigp3r0zb4sklwksv5zahsgkdp-libSystem-11.0.0/include
...
-isystem /nix/store/wlp2bii0r52zh2p7bkp84v0jwqj22ya9-libcxx-11.1.0-dev/include/c++/v1
```

Because `libSystem` is added to `-isystem` before `libcxx`, the `cmath` file from `libcxx` includes `math.h` from `libSystem` instead of from `libcxx`, compilation breaks. `libcxx` needs its own `math.h`, because it redefines macros such as `signbit` as functions and then refers to them as such (e.g. `::signbit`).

I'm not very experienced with C/C++, so I could use some opinions on how this conflict should be handled. Thank you!

/cc @toonn
