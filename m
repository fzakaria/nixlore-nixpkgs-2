From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Eventual near-hangs with transparent hugepages
Date: Thu, 19 Jan 2023 09:43:37 +0000
Message-ID: <211548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211548
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After the system was operative for some time, applications attempting to fault in memory previously subjected to `MADV_HUGEPAGE` will cause 100% kernel CPU usage for a significant amount of time. This appears like a hang, but usually resolves after several seconds or minutes.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Boot the system
2. Run it for some time, perform various operations (presumably to cause fragmentation of physical RAM)
3. Compile and run the following reproducer (possibly adjust `len` a bit according to machine RAM size, mine has 8GB):
```
#include <sys/mman.h>

int main()
{
        size_t len = 1ULL << 30;
        char *ptr = mmap(0, len, PROT_READ | PROT_WRITE, MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
        if (ptr == MAP_FAILED) {
                return 1;
        }
        if (madvise(ptr, len, MADV_HUGEPAGE) < 0) {
                return 1;
        }
        for (size_t i = 0; i < len; i += 1 << 21) {
                ptr[i] = 1;
        }
}
```
4. If the reproducer finishes quickly, go to step 2 and try again after some time.

### Expected behavior
The program finishes very quickly, taking at most a couple of seconds.

### Actual behavior
The program runs for minutes. Checking e.g. in htop one sees the memory usage remaining constant for large amounts of time while the kernel CPU usage is near 100%.

### Additional context
I originally noticed the behavior in libvirt/qemu VMs starting about a month ago. Relevant updates in this timeframe seem to include kernel 6.0->6.1, qemu 7.1.0->7.2.0 and possibly libvirt 8.9.0->8.10.0. While it's very likely a kernel bug or misconfiguration, it may have existed before 6.1 and be uncovered by an update in the virtualization stack enabling transparent hugepage support.

### Notify maintainers
@TredwellGit @Ma27 @NeQuissimus @alyssais @thoughtpolice kernel maintainers
@edolstra @alyssais QEMU maintainers
@fpletz @globin @lovesegfault libvirt maintainers

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.3, NixOS, 23.05 (Stoat), 23.05.20230115.6dccdc4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.12.0`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/211548
