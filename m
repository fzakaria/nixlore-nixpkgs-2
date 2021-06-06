From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: fix build vs host tool confusion
Date: Sun, 06 Jun 2021 08:12:39 +0000
Message-ID: <125668.c855358666@nixpkgs.nixlore.dev>
In-Reply-To: <125668@nixpkgs.nixlore.dev>
References: <125668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125668#issuecomment-855358666
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM! The only thing that is failing to build for me is the Linux kernel, but it's most likely unrelated:
```
error: builder for '/nix/store/66r6q1d0wr10iz68i77qzfgrhfb2y5zk-linux-armv7l-unknown-linux-gnueabihf-5.12.7.drv' failed with exit code 1;
       last 10 log lines:
       >   MODPOST vmlinux.symvers
       >   MODINFO modules.builtin.modinfo
       >   GEN     modules.builtin
       >   LD      .tmp_vmlinux.kallsyms1
       > /nix/store/69v26s02bc8lqpflhc95rqn1gczv6dc2-armv7l-unknown-linux-gnueabihf-binutils-2.35.1/bin/armv7l-unknown-linux-gnueabihf-ld: warning: unrecognized --build-id style ignored
       > /nix/store/69v26s02bc8lqpflhc95rqn1gczv6dc2-armv7l-unknown-linux-gnueabihf-binutils-2.35.1/bin/armv7l-unknown-linux-gnueabihf-ld: drivers/net/ethernet/micrel/ks8851_common.o: in function `ks8851_probe_common':
       > ks8851_common.c:(.text+0x179c): undefined reference to `__this_module'
       > /nix/store/69v26s02bc8lqpflhc95rqn1gczv6dc2-armv7l-unknown-linux-gnueabihf-binutils-2.35.1/bin/armv7l-unknown-linux-gnueabihf-ld: ks8851_common.c:(.text+0x17a0): undefined reference to `__this_module'
       > make[1]: *** [/build/linux-5.12.7/Makefile:1199: vmlinux] Error 1
       > make: *** [../Makefile:215: __sub-make] Error 2
       For full logs, run 'nix log /nix/store/66r6q1d0wr10iz68i77qzfgrhfb2y5zk-linux-armv7l-unknown-linux-gnueabihf-5.12.7.drv'.
```
