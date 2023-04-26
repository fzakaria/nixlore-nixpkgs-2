From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] timeloop: unstable-2022-11-29 -> unstable-2023-04-21
Date: Wed, 26 Apr 2023 16:57:56 +0000
Message-ID: <228251.c1523758581@nixpkgs.nixlore.dev>
In-Reply-To: <228251@nixpkgs.nixlore.dev>
References: <228251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228251#issuecomment-1523758581
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```bash
src/applications/mapper/mapper.cpp:273:24: error: 'open_memstream' is only available on macOS 10.13 or newer [-Werror,-Wunguarded-availability-new]
    FILE* cfg_stream = open_memstream(&cfg_string_, &len);
                       ^~~~~~~~~~~~~~
/nix/store/9dp7qilx0wfg305zk8bhlcb26v2r4vg3-libSystem-11.0.0/include/stdio.h:357:7: note: 'open_memstream' has been marked as being introduced in macOS 10.13 here, but the deployment target is macOS 10.12.0
FILE *open_memstream(char **__bufp, size_t *__sizep) __API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0), watchos(4.0));
      ^
src/applications/mapper/mapper.cpp:273:24: note: enclose 'open_memstream' in a __builtin_available check to silence this warning
    FILE* cfg_stream = open_memstream(&cfg_string_, &len);
                       ^~~~~~~~~~~~~~
1 error generated.
scons: *** [build/applications/mapper/mapper.o] Error 1
```

A workaround is to add `export MACOSX_DEPLOYMENT_TARGET=10.13` in `preConfigure` on x86_64-darwin.
