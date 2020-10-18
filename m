From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidia_x11.persistenced: fix build
Date: Sun, 18 Oct 2020 18:12:17 +0000
Message-ID: <100991.c711348960@nixpkgs.nixlore.dev>
In-Reply-To: <100991@nixpkgs.nixlore.dev>
References: <100991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100991#issuecomment-711348960
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

just ran into this again:
```
build flags: SHELL=/nix/store/k8p54jg8ipvnfz435mayf5bnqhw4qqap-bash-4.4-p23/bin/bash
/nix/store/k8p54jg8ipvnfz435mayf5bnqhw4qqap-bash-4.4-p23/bin/bash: pkg-config: command not found
   CC           command_server.c
In file included from /nix/store/a2n8nrsf215x01a7fv8l94crdjwf69pa-glibc-2.32-dev/include/bits/libc-header-start.h:33,
                 from /nix/store/a2n8nrsf215x01a7fv8l94crdjwf69pa-glibc-2.32-dev/include/stdlib.h:25,
                 from command_server.c:28:
/nix/store/a2n8nrsf215x01a7fv8l94crdjwf69pa-glibc-2.32-dev/include/features.h:187:3: warning: #warning "_BSD_SOURCE and _SVID_SOURCE are deprecated, use _DEFAULT_SOURCE" [-Wcpp]
  187 | # warning "_BSD_SOURCE and _SVID_SOURCE are deprecated, use _DEFAULT_SOURCE"
      |   ^~~~~~~
In file included from nvidia-persistenced.h:33,
                 from command_server.c:32:
nvpd_rpc.h:9:10: fatal error: rpc/rpc.h: No such file or directory
    9 | #include <rpc/rpc.h>
      |          ^~~~~~~~~~~
compilation terminated.
make: *** [Makefile:138: _out/Linux_x86_64/command_server.o] Error 1
builder for '/nix/store/b3nqq2njbqnsrkrxm6k9dk6yj8cfwvi2-nvidia-persistenced-455.28.drv' failed with exit code 2
building '/nix/store/xpv0fv2z8daxqzafg23xcm7v378y0crs-xserver-wrapper.drv'...
error: build of '/nix/store/b3nqq2njbqnsrkrxm6k9dk6yj8cfwvi2-nvidia-persistenced-455.28.drv' on 'ssh://build' failed: builder for '/nix/store/b3nqq2njbqnsrkrxm6k9dk6yj8cfwvi2-nvidia-persistenced-455.28.drv' failed with exit code 2
builder for '/nix/store/b3nqq2njbqnsrkrxm6k9dk6yj8cfwvi2-nvidia-persistenced-455.28.drv' failed with exit code 1
cannot build derivation '/nix/store/bh42kafz7dr088nmribq10ghi73ba77b-system-path.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/gmnyvqpdmh83nkkzfzhgv1f6bciv9s1b-nixos-system-jon-desktop-21.03.git.396f3407a28.drv': 1 dependencies couldn't be built
error: build of '/nix/store/gmnyvqpdmh83nkkzfzhgv1f6bciv9s1b-nixos-system-jon-desktop-21.03.git.396f3407a28.drv' failed

```
merging
