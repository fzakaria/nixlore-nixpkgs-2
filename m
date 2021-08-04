From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] boost: use b2 from boost-build for building
Date: Wed, 04 Aug 2021 20:51:32 +0000
Message-ID: <132597.c892965507@nixpkgs.nixlore.dev>
In-Reply-To: <132597@nixpkgs.nixlore.dev>
References: <132597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132597#issuecomment-892965507
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh, usually this means that there's a failure somewhere before that (which are really hard to spot) which causes the build as a whole to fail (quite late). The only thing I could find is the following:

```
/nix/store/xpqia918b3l2gx7sj2b2is04a49v88c8-riscv64-unknown-linux-gnu-binutils-2.35.1/bin/riscv64-unknown-linux-gnu-ld: bin.v2/libs/test/build/gcc-cross/release/threading-multi/visibility-hidden/execution_monitor.o: in function `.L0 ':
execution_monitor.cpp:(.text+0xa92): warning: fedisableexcept is not implemented and will always fail
/nix/store/xpqia918b3l2gx7sj2b2is04a49v88c8-riscv64-unknown-linux-gnu-binutils-2.35.1/bin/riscv64-unknown-linux-gnu-ld: execution_monitor.cpp:(.text+0xa62): warning: feenableexcept is not implemented and will always fail
```

Not sure how serious this is, but “will always fail” sounds like it maybe could be the culprit?
