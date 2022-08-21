From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] u-boot: 22.01 -> 22.07
Date: Sun, 21 Aug 2022 15:05:20 +0000
Message-ID: <186971.c1221563181@nixpkgs.nixlore.dev>
In-Reply-To: <186971@nixpkgs.nixlore.dev>
References: <186971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186971#issuecomment-1221563181
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR seems to have broken `ubootTools` on x86_64-linux (and by extension `diffoscope`):
```
  tools/mkeficapsule.c:18:10: fatal error: uuid/uuid.h: No such file or directory
     18 | #include <uuid/uuid.h>
        |          ^~~~~~~~~~~~~
  compilation terminated.
  make[1]: *** [scripts/Makefile.host:95: tools/mkeficapsule] Error 1
  make[1]: *** Waiting for unfinished jobs....
  /nix/store/vhf2cr6immz4qdxd83y025fnxim8mmfg-binutils-2.38/bin/ld: cannot find -ltinfo: No such file or directory
  collect2: error: ld returned 1 exit status
  make[1]: *** [scripts/Makefile.host:95: tools/kwboot] Error 1
  make: *** [Makefile:1906: tools] Error 2
```
PR #170564 added `libuuid` to the `buildInputs`, as well as other things, which I think could fix it.
