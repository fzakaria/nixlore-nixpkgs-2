From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: strip debug symbols (closure size)
Date: Thu, 28 Oct 2021 23:41:41 +0000
Message-ID: <141942.c954301443@nixpkgs.nixlore.dev>
In-Reply-To: <141942@nixpkgs.nixlore.dev>
References: <141942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141942#issuecomment-954301443
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAICS this PR has broken `pkgsCross.armv7l-hf-multiplatform.linuxPackages_latest.zfs` because `strip` cannot be found:
```
make[3]: Leaving directory '/nix/store/7vl0711545a8ayb1psgc18av6pszk4ya-linux-armv7l-unknown-linux-gnueabihf-5.14.14-dev/lib/modules/5.14.14/build'
make[2]: Leaving directory '/build/source/module'
make[2]: Entering directory '/build/source'
[ -x ./scripts/zfs-tests.sh ] && \
    ./scripts/zfs-tests.sh -c
Missing helper script common.sh
make[2]: [Makefile:1485: all-local] Error 1 (ignored)
make[2]: Leaving directory '/build/source'
make[1]: Leaving directory '/build/source'
xargs: strip: No such file or directory
```
