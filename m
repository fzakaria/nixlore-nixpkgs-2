From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: pass --with-build-sysroot=/
Date: Sat, 23 Jul 2022 17:43:35 +0000
Message-ID: <181943.c1193162258@nixpkgs.nixlore.dev>
In-Reply-To: <181943@nixpkgs.nixlore.dev>
References: <181943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181943#issuecomment-1193162258
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While at it fixed correct headers passing to `--with-native-system-headers-dir=` in `host != target` case: we were passing host's headers where intention was to pass target's headers. Noticed the mismatch as a build failure on `pkgsCross.powernv.stdenv.cc` on `darwin` where `sys/sdt.h` is present in host's headers (`libSystem`) but not target's headers (`glibc`).
