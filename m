From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] liburing: fix build on 32-bit ARM
Date: Fri, 23 Apr 2021 20:16:13 +0000
Message-ID: <120454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120454
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Both cross and native builds on 32-bit ARM fail with the following error:
```
double-poll-crash.c:69: warning: "__NR_io_uring_setup" redefined
   69 | #define __NR_io_uring_setup 425
      |
In file included from /nix/store/83q8jcps9kqg0w7bnf9ddyyh9jx3ac5l-glibc-2.32-40-dev/include/asm/unistd.h:27,
                 from /nix/store/83q8jcps9kqg0w7bnf9ddyyh9jx3ac5l-glibc-2.32-40-dev/include/sys/syscall.h:24,
                 from double-poll-crash.c:12:
/nix/store/83q8jcps9kqg0w7bnf9ddyyh9jx3ac5l-glibc-2.32-40-dev/include/asm/unistd-common.h:382: note: this is the location of the previous definition
  382 | #define __NR_io_uring_setup (__NR_SYSCALL_BASE + 425)
      |
double-poll-crash.c: In function 'main':
double-poll-crash.c:153:11: error: '__NR_mmap' undeclared (first use in this function)
  153 |   syscall(__NR_mmap, 0x1ffff000ul, 0x1000ul, 0ul, 0x32ul, -1, 0ul);
      |           ^~~~~~~~~
double-poll-crash.c:153:11: note: each undeclared identifier is reported only once for each function it appears in
make[1]: *** [Makefile:144: double-poll-crash] Error 1
make[1]: Leaving directory '/build/liburing/test'
make: *** [Makefile:13: all] Error 2
builder for '/nix/store/2z8qpmjia5jq1nibw83k9jv2xj7xhcwa-liburing-2.0.drv' failed with exit code 2
```
This issue has been fixed upstream, so I just applied the relevant patch.

cc @thoughtpolice

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/120454
base-commit: 6e4f8b06f5e396df212474f497ba77d5157a6ef2
