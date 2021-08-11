From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hydra-unstable: add missing perl deps
Date: Wed, 11 Aug 2021 10:54:46 +0000
Message-ID: <133482.c896720382@nixpkgs.nixlore.dev>
In-Reply-To: <133482@nixpkgs.nixlore.dev>
References: <133482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133482#issuecomment-896720382
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to be working, there is still a failure after that, I'm not sure if it's not just a flaky test

Here is the failure
```
Building Hash-SharedMem
clang -I/nix/store/hvfg331bylcqhd07383053adswfbjjwi-perl-5.32.1/lib/perl5/5.32.1/darwin-thread-multi-2leve
env LD_RUN_PATH=/nix/store/hvfg331bylcqhd07383053adswfbjjwi-perl-5.32.1/lib/perl5/5.32.1/darwin-thread-mul
clang -I/nix/store/hvfg331bylcqhd07383053adswfbjjwi-perl-5.32.1/lib/perl5/5.32.1/darwin-thread-multi-2leve
env LD_RUN_PATH=/nix/store/hvfg331bylcqhd07383053adswfbjjwi-perl-5.32.1/lib/perl5/5.32.1/darwin-thread-mul
...skipping...
t/magic.t .......... ^Mt/magic.t .......... 1/678 ^M                              ^Mt/magic.t .......... o
t/many.t ........... ^Mt/many.t ........... 1/1803 ^Mt/many.t ........... 28/1803 ^Mt/many.t ........... 6
t/method.t ......... ^Mt/method.t ......... 1/375 ^M                              ^Mt/method.t ......... o
t/mode.t ........... ^Mt/mode.t ........... 1/2323 ^M                                ^Mt/mode.t ..........
t/octet.t .......... ^Mt/octet.t .......... 1/756 can't open shared hash /private/tmp/nix-build-perl5.32.1
# Looks like your test exited with 92 just after 704.
^M                              ^Mt/octet.t .......... Dubious, test returned 92 (wstat 23552, 0x5c00)
Failed 52/756 subtests
t/op.t ............. ^Mt/op.t ............. 1/388 ^Mt/op.t ............. 241/388 ^M
t/perm.t ........... ^Mt/perm.t ........... 1/91 ^M                            ^Mt/perm.t ........... ok
t/pod_cvg.t ........ ^M                          ^Mt/pod_cvg.t ........ skipped: Test::Pod::Coverage not a
t/pod_syn.t ........ ^M                          ^Mt/pod_syn.t ........ skipped: Test::Pod not available
t/rename.t ......... ^Mt/rename.t ......... 1/44 ^M                            ^Mt/rename.t ......... ok
t/snapshot.t ....... ^Mt/snapshot.t ....... 1/89 ^M                            ^Mt/snapshot.t ....... ok
t/taint.t .......... ^Mt/taint.t .......... 1/834 ^M                              ^Mt/taint.t .......... o
t/tally.t .......... ^Mt/tally.t .......... 1/149 ^M                              ^Mt/tally.t .......... o
t/threads.t ........ ^Mt/threads.t ........ 1/44 ^Mt/threads.t ........ 3/44 ^M
t/tidy.t ........... ^Mt/tidy.t ........... 1/12 ^M                            ^Mt/tidy.t ........... ok
t/tie.t ............ ^Mt/tie.t ............ 1/134 ^M                              ^Mt/tie.t ............ o
t/version_synch.t .. ^Mt/version_synch.t .. 1/4 ^M                          ^Mt/version_synch.t .. ok

Test Summary Report
-------------------
t/octet.t        (Wstat: 23552 Tests: 704 Failed: 0)
  Non-zero exit status: 92
  Parse errors: Bad plan.  You planned 756 tests but ran 704.
Files=31, Tests=39796, 157 wallclock secs ( 2.66 usr  0.45 sys + 144.61 cusr  3.45 csys = 151.17 CPU)
Result: FAIL
Failed 1/31 test programs. 0/39796 subtests failed.
```

At least it builds.
@Ma27 could you apply the fix the HashSharedMem suggested by @stigtsp
