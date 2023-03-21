From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: 7.2.0 -> 8.0.0
Date: Tue, 21 Mar 2023 16:58:13 +0000
Message-ID: <221547.c1478256884@nixpkgs.nixlore.dev>
In-Reply-To: <221547@nixpkgs.nixlore.dev>
References: <221547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221547#issuecomment-1478256884
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alyssais on the other hand, on aarch64-darwin we also had 1 test failure with 7.2.0, which now appears fixed on 8.0.0, so while the specific test changed, we're trading one SIGABRT for another, so the overall level of failure isn't actually increasing...

```
...
Summary of Failures:

 57/614 qemu:qtest+qtest-x86_64 / qtest-x86_64/migration-test                     ERROR            176.09s   killed by signal 6 SIGABRT
335/614 qemu:qtest+qtest-aarch64 / qtest-aarch64/readconfig-test                  TIMEOUT         1500.14s   killed by signal 15 SIGTERM
344/614 qemu:qtest+qtest-alpha / qtest-alpha/readconfig-test                      TIMEOUT         1500.02s   killed by signal 15 SIGTERM
353/614 qemu:qtest+qtest-arm / qtest-arm/readconfig-test                          TIMEOUT         1500.01s   killed by signal 15 SIGTERM
361/614 qemu:qtest+qtest-avr / qtest-avr/readconfig-test                          TIMEOUT         1500.01s   killed by signal 15 SIGTERM
372/614 qemu:qtest+qtest-cris / qtest-cris/readconfig-test                        TIMEOUT         1500.01s   killed by signal 15 SIGTERM
383/614 qemu:qtest+qtest-hppa / qtest-hppa/readconfig-test                        TIMEOUT         1500.01s   killed by signal 15 SIGTERM
395/614 qemu:qtest+qtest-i386 / qtest-i386/readconfig-test                        TIMEOUT         1500.01s   killed by signal 15 SIGTERM
406/614 qemu:qtest+qtest-loongarch64 / qtest-loongarch64/readconfig-test          TIMEOUT         1500.01s   killed by signal 15 SIGTERM
412/614 qemu:qtest+qtest-m68k / qtest-m68k/readconfig-test                        TIMEOUT         3239.43s   killed by signal 15 SIGTERM
417/614 qemu:qtest+qtest-microblaze / qtest-microblaze/readconfig-test            TIMEOUT         3239.42s   killed by signal 15 SIGTERM
430/614 qemu:qtest+qtest-microblazeel / qtest-microblazeel/readconfig-test        TIMEOUT         3239.43s   killed by signal 15 SIGTERM
440/614 qemu:qtest+qtest-mips / qtest-mips/readconfig-test                        TIMEOUT         3239.43s   killed by signal 15 SIGTERM
449/614 qemu:qtest+qtest-mips64 / qtest-mips64/readconfig-test                    TIMEOUT         3239.42s   killed by signal 15 SIGTERM
462/614 qemu:qtest+qtest-mips64el / qtest-mips64el/readconfig-test                TIMEOUT         3239.42s   killed by signal 15 SIGTERM
469/614 qemu:qtest+qtest-mipsel / qtest-mipsel/readconfig-test                    TIMEOUT         3239.43s   killed by signal 15 SIGTERM
481/614 qemu:qtest+qtest-nios2 / qtest-nios2/readconfig-test                      TIMEOUT         3239.42s   killed by signal 15 SIGTERM
489/614 qemu:qtest+qtest-or1k / qtest-or1k/readconfig-test                        TIMEOUT         1500.07s   killed by signal 15 SIGTERM
496/614 qemu:qtest+qtest-ppc / qtest-ppc/readconfig-test                          TIMEOUT         1500.07s   killed by signal 15 SIGTERM
506/614 qemu:qtest+qtest-ppc64 / qtest-ppc64/readconfig-test                      TIMEOUT         1500.06s   killed by signal 15 SIGTERM
515/614 qemu:qtest+qtest-riscv32 / qtest-riscv32/readconfig-test                  TIMEOUT         1500.06s   killed by signal 15 SIGTERM
521/614 qemu:qtest+qtest-riscv64 / qtest-riscv64/readconfig-test                  TIMEOUT         1500.06s   killed by signal 15 SIGTERM
536/614 qemu:qtest+qtest-rx / qtest-rx/readconfig-test                            TIMEOUT         1500.07s   killed by signal 15 SIGTERM
580/614 qemu:qtest+qtest-s390x / qtest-s390x/readconfig-test                      TIMEOUT         1500.07s   killed by signal 15 SIGTERM
585/614 qemu:qtest+qtest-sh4 / qtest-sh4/readconfig-test                          TIMEOUT         1500.06s   killed by signal 15 SIGTERM
587/614 qemu:qtest+qtest-sh4eb / qtest-sh4eb/readconfig-test                      TIMEOUT         1500.01s   killed by signal 15 SIGTERM
588/614 qemu:qtest+qtest-sparc / qtest-sparc/readconfig-test                      TIMEOUT         1500.01s   killed by signal 15 SIGTERM
589/614 qemu:qtest+qtest-sparc64 / qtest-sparc64/readconfig-test                  TIMEOUT         1500.01s   killed by signal 15 SIGTERM
590/614 qemu:qtest+qtest-tricore / qtest-tricore/readconfig-test                  TIMEOUT         1500.01s   killed by signal 15 SIGTERM
591/614 qemu:qtest+qtest-x86_64 / qtest-x86_64/readconfig-test                    TIMEOUT         1500.01s   killed by signal 15 SIGTERM
592/614 qemu:qtest+qtest-xtensa / qtest-xtensa/readconfig-test                    TIMEOUT         1500.01s   killed by signal 15 SIGTERM
593/614 qemu:qtest+qtest-xtensaeb / qtest-xtensaeb/readconfig-test                TIMEOUT         1500.01s   killed by signal 15 SIGTERM

Ok:                 516 
Expected Fail:      0   
Fail:               1   
Unexpected Pass:    0   
Skipped:            66  
Timeout:            31  

Full log written to /private/tmp/nix-build-qemu-7.2.0.drv-0/qemu-7.2.0/build/meson-logs/testlog.txt
FAILED: meson-internal__test 
/nix/store/0wad2a3i9dykic6dlwqpqn7zm6xvdr6v-meson-0.64.1/bin/meson test --no-rebuild --no-stdsplit --print-errorlogs
ninja: build stopped: subcommand failed.
```
