From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: conftest inside of a 'nix builld' is coredumping.
Date: Fri, 21 Jan 2022 20:12:29 +0000
Message-ID: <154938.c1018825938@nixpkgs.nixlore.dev>
In-Reply-To: <154938@nixpkgs.nixlore.dev>
References: <154938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154938#issuecomment-1018825938
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TL;DR: Just a noisy failure of a feature test, which shouldn't impact anything.

----

I think I've found the source of this segfault. I didn't realize that `conftest` is just the name of the binary for all the `autoconf/make/gen/whatever` functionality tests (e.g. the `checking for wchar_t... yes` you see flying by), so it took a bit of digging until I realized this.

I decided to just clone `gettext` from source and try to build it without the Nix sandbox to make sure it wasn't just an issue with that. I needed to use an older version of `autoconf` and `automake`, because the v0.21 tag only supports up to `autoconf 2.69` and `automake 1.16` (21.05+ have newer versions), but after that I was able to get a more-informative segfault that hinted at its origin:

```
Jan 21 11:30:27 scadrial systemd-coredump[988795]: [🡕] Process 988793 (conftest) of user 1000 dumped core.
                                                   
                                                   Found module /home/vin/workspace/vcs/gettext/libtextstyle/conftest without build-id.
                                                   Found module linux-vdso.so.1 with build-id: 4d8933d129df4d3bca615f305023b1a171cd9795
                                                   Found module ld-linux-x86-64.so.2 with build-id: 38035ba01548a26f962b62aacd1f457428c44b60
                                                   Found module libc.so.6 with build-id: fe5202e764d559678d6a40b026c77838ba5dda44
                                                   Stack trace of thread 988793:
                                                   #0  0x00007f15ce4cdbaa raise (libc.so.6 + 0x3bbaa)
                                                   #1  0x00007f15ce4b8523 abort (libc.so.6 + 0x26523)
                                                   #2  0x00007f15ce50e2e8 __libc_message (libc.so.6 + 0x7c2e8)
                                                   #3  0x00007f15ce50e312 __libc_fatal (libc.so.6 + 0x7c312)
                                                   #4  0x00007f15ce4fcd2d __vfprintf_internal (libc.so.6 + 0x6ad2d)
                                                   #5  0x00007f15ce5072be __vsprintf_internal (libc.so.6 + 0x752be)
                                                   #6  0x00007f15ce5999c9 __sprintf_chk (libc.so.6 + 0x1079c9)
                                                   #7  0x00000000004010b0 n/a (/home/vin/workspace/vcs/gettext/libtextstyle/conftest + 0x10b0)
```

So I then focused my efforts inside the `libtextstyle` subdir and rigged up a "watcher" that would kill the configure process as soon as possible after it logged a segfault using the following:

```
$ journalctl -ft systemd-coredump --since @(date +%s) | awk '/dumped core/ { system("pkill -f \"^/nix/store/ynpihpad0201sz78m8lnl7m0x6r1ks1b-bash-5.1-p8/bin/bash ./configure\"") }'
```

which gave even more hints at the issue -- the last few lines of logging that were output after it was terminated were:

```
checking whether printf supports the 'F' directive... yes
checking whether printf supports the 'n' directive... no
checking whether printf supports the 'ls' directive... yes
[...]
checking whether printf survives out-of-memory conditions... Terminated
```

Then, I searched inside the `config.log` for `core dump` and related strings until I found that it happened while it was `checking whether printf supports the 'n' directive`. It prints the file that failed in the log, so I copied the contents out and compiled it myself (for the curious, I've uploaded it as a gist here: https://gist.github.com/cole-h/74fcf00541f68f4da1d405593ddfb7c5). After running it outside of the `nix develop` shell, I was unable to reproduce (and yet I could inside of it), so that led me to look at my env vars...

I tried adding pretty much every `NIX_*` env var to my outside-`nix develop` invocation until I found a combination that reproduced the issue:

```
$ NIX_HARDENING_ENABLE='fortify stackprotector pic strictoverflow relro bindnow' NIX_CC_WRAPPER_TARGET_HOST_x86_64_unknown_linux_gnu=1 gcc -o conftest -g -O2 conftest.c
$ ./conftest
*** %n in writable segment detected ***
fish: Job 1, './conftest' terminated by signal SIGABRT (Abort)
```

(Yes, both the `NIX_HARDENING_ENABLE` and `NIX_CC_WRAPPER_TARGET_HOST` env vars are necessary to reproduce.)

Next, I went to ye olde search engine and looked around for where `*** %n in writable segment detected ***` came from. This led me to the `gnulib` mailing list: https://lists.gnu.org/archive/html/bug-gnulib/2009-02/msg00106.html. So it looks like the `fortify` hardening is what causes this (though I still don't know why the `NIX_CC_WRAPPER_TARGET_HOST` env var is also necessary to reproduce...). However, this appears to be OK; quoting Bruno Habile from that email: "This is fine: it explains why on this glibc system, the snprintf is not fully ISO C99 compliant."

So this just looks like the feature test is failing (though in a somewhat noisy way...), and all-in-all I agree with Bruno that this is "fine".

---

Since I don't think this is a problem with Nixpkgs, should this issue be closed?
