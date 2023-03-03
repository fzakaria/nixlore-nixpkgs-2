From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgit2: 1.5.1 -> 1.6.1
Date: Fri, 03 Mar 2023 08:14:50 +0000
Message-ID: <218707.c1453140945@nixpkgs.nixlore.dev>
In-Reply-To: <218707@nixpkgs.nixlore.dev>
References: <218707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218707#issuecomment-1453140945
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect claims f04260448a6a71830911c38323ee95bb803ed78e `libgit2: 1.5.1 -> 1.6.1` broke `rav1e` build in `staging` as:
```
$ nix build --no-link -f. -L rav1e
...
rav1e>   cargo:warning=In file included from libgit2/src/libgit2/pack.h:21,
rav1e>   cargo:warning=                 from libgit2/src/libgit2/delta.h:10,
rav1e>   cargo:warning=                 from libgit2/src/libgit2/apply.c:18:
rav1e>   cargo:warning=libgit2/src/util/zstream.h:12:10: fatal error: zlib.h: No such file or directory
rav1e>   cargo:warning=   12 | #include <zlib.h>
rav1e>   cargo:warning=      |          ^~~~~~~~
rav1e>   cargo:warning=compilation terminated.
```
