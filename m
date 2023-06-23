From: "kevinboulain" <kevinboulain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/75] python3Packages: don't propagate build-platform cffi
Date: Fri, 23 Jun 2023 21:08:41 +0000
Message-ID: <221951.c1604971284@nixpkgs.nixlore.dev>
In-Reply-To: <221951@nixpkgs.nixlore.dev>
References: <221951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221951#issuecomment-1604971284
X-GitHub-Login: kevinboulain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> argon2-cffi fails for other reasons, so I can't check exactly which dependencies are required.

Are you perhaps also hitting this (when compiling `argon2-cffi-bindings` though)?
```
armv6l-unknown-linux-gnueabihf-gcc: error: unrecognized command-line option ‘-msse2’ 
```
I was able to work around that by setting: [`ARGON2_CFFI_USE_SSE2 = 0`](https://github.com/hynek/argon2-cffi-bindings/blob/89df7eac3fd31d3d500b97783af9a05961b1564c/src/_argon2_cffi_bindings/_ffi_build.py#L12).

At least, your patch does help since it fixes:
```
ModuleNotFoundError: No module named '_cffi_backend'
```
for me.
