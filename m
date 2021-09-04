From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [Backport release-21.05] Kernels 2021-09-03
Date: Sat, 04 Sep 2021 23:54:00 +0000
Message-ID: <136679.c913056757@nixpkgs.nixlore.dev>
In-Reply-To: <136679@nixpkgs.nixlore.dev>
References: <136679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136679#issuecomment-913056757
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 this broke hardened 5.10 in release-21.05

```
$ nix-env -iA linuxPackages_hardened.kernel
[...]
stripping FHS paths in `./usr/Makefile'...
stripping FHS paths in `./usr/include/Makefile'...
stripping FHS paths in `./virt/Makefile'...
stripping FHS paths in `./virt/lib/Makefile'...
patching script interpreter paths in scripts/ld-version.sh
scripts/ld-version.sh: interpreter directive changed from "#!/usr/bin/awk -f" to "/nix/store/4xkhd51k7y6g9vi2h9kfvcxd67k3v3f1-gawk-5.1.0/bin/awk -f"
applying patch /nix/store/mnlqwys9dxznjcvq4w3s0435s9ql8qv8-bridge-stp-helper.patch
patching file net/bridge/br_private.h
Hunk #1 succeeded at 46 with fuzz 2 (offset 7 lines).
applying patch /nix/store/mbz5gln1q4swlzmqs2399br98qjif9kn-request-key-helper.patch
patching file security/keys/request_key.c
applying patch /nix/store/qkis59mz9ibb67n82zfc7c2cnbbwlpp0-linux-hardened-5.10.61-hardened1.patch
patching file Documentation/admin-guide/kernel-parameters.txt
patching file Documentation/admin-guide/sysctl/kernel.rst
patching file Documentation/networking/ip-sysctl.rst
patching file Makefile
Hunk #1 FAILED at 2.
1 out of 1 hunk FAILED -- saving rejects to file Makefile.rej
patching file arch/Kconfig
patching file arch/arm64/Kconfig
patching file arch/arm64/configs/defconfig
patching file arch/arm64/include/asm/elf.h
patching file arch/x86/Kconfig
patching file arch/x86/configs/x86_64_defconfig
patching file arch/x86/entry/vdso/vma.c
patching file arch/x86/include/asm/elf.h
patching file arch/x86/kernel/cpu/common.c
patching file arch/x86/kernel/process.c
patching file arch/x86/kernel/sys_x86_64.c
patching file arch/x86/mm/init_32.c
patching file arch/x86/mm/init_64.c
patching file arch/x86/mm/tlb.c
patching file block/blk-mq.c
patching file drivers/ata/libata-core.c
patching file drivers/char/Kconfig
patching file drivers/tty/Kconfig
patching file drivers/tty/tty_io.c
patching file drivers/usb/core/Makefile
patching file drivers/usb/core/hub.c
patching file drivers/usb/core/sysctl.c
patching file drivers/usb/core/usb.c
patching file fs/exec.c
patching file fs/inode.c
patching file fs/namei.c
patching file fs/nfs/Kconfig
patching file fs/proc/Kconfig
patching file fs/stat.c
patching file fs/userfaultfd.c
patching file include/linux/cache.h
patching file include/linux/capability.h
patching file include/linux/fs.h
patching file include/linux/fsnotify.h
patching file include/linux/gfp.h
patching file include/linux/highmem.h
patching file include/linux/interrupt.h
patching file include/linux/kobject_ns.h
patching file include/linux/mm.h
patching file include/linux/percpu.h
patching file include/linux/perf_event.h
patching file include/linux/slab.h
patching file include/linux/slub_def.h
patching file include/linux/string.h
patching file include/linux/sysctl.h
patching file include/linux/tty.h
patching file include/linux/usb.h
patching file include/linux/user_namespace.h
patching file include/linux/vmalloc.h
patching file include/net/tcp.h
patching file init/Kconfig
patching file kernel/audit.c
patching file kernel/bpf/core.c
patching file kernel/bpf/syscall.c
patching file kernel/capability.c
patching file kernel/events/core.c
patching file kernel/fork.c
patching file kernel/rcu/tiny.c
patching file kernel/rcu/tree.c
patching file kernel/sched/fair.c
patching file kernel/softirq.c
patching file kernel/sysctl.c
patching file kernel/time/hrtimer.c
patching file kernel/time/timer.c
patching file kernel/user_namespace.c
patching file lib/Kconfig.debug
patching file lib/irq_poll.c
patching file lib/kobject.c
patching file lib/nlattr.c
patching file lib/vsprintf.c
patching file mm/Kconfig
patching file mm/Kconfig.debug
patching file mm/mmap.c
patching file mm/page_alloc.c
patching file mm/slab.h
patching file mm/slab_common.c
patching file mm/slub.c
patching file mm/swap.c
patching file mm/util.c
patching file net/core/dev.c
patching file net/ipv4/Kconfig
patching file net/ipv4/sysctl_net_ipv4.c
patching file net/ipv4/tcp_input.c
patching file scripts/Makefile.modpost
patching file scripts/gcc-plugins/Kconfig
patching file scripts/mod/modpost.c
patching file security/Kconfig
patching file security/Kconfig.hardening
patching file security/selinux/Kconfig
patching file security/selinux/hooks.c
patching file security/selinux/selinuxfs.c
patching file security/yama/Kconfig
patching file tools/perf/Documentation/security.txt
patching file tools/perf/util/evsel.c
builder for '/nix/store/g37sj2w6m7aj3sy52m1llxhq3yqmixhx-linux-config-5.10.62.drv' failed with exit code 1
cannot build derivation '/nix/store/xq3iggrgbvckxwcag0yfmhb6813xq824-linux-5.10.62.drv': 1 dependencies couldn't be built
error: build of '/nix/store/xq3iggrgbvckxwcag0yfmhb6813xq824-linux-5.10.62.drv' failed
```
