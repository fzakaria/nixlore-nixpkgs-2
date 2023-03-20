From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: 7.2.0 -> 8.0.0
Date: Mon, 20 Mar 2023 20:12:56 +0000
Message-ID: <221547.c1476868362@nixpkgs.nixlore.dev>
In-Reply-To: <221547@nixpkgs.nixlore.dev>
References: <221547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221547#issuecomment-1476868362
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From running locally:
```
256/648 qemu:qtest+qtest-arm / qtest-arm/qmp-test                                          OK                 0.81s   4 subtests passedassed

Unknown TAP version. The first line MUST be `TAP version <int>`. Assuming version 12.

257/648 qemu:qtest+qtest-arm / qtest-arm/qmp-cmd-test                                      OK                12.86s   65 subtests passedssedd

Unknown TAP version. The first line MUST be `TAP version <int>`. Assuming version 12.

258/648 qemu:qtest+qtest-arm / qtest-arm/npcm7xx_watchdog_timer-test                       ERROR             48.08s   killed by signal 6 SIGABRT
>>> G_TEST_DBUS_DAEMON=/private/tmp/nix-build-qemu-8.0.0-rc0.drv-0/qemu-8.0.0-rc0/tests/dbus-vmstate-daemon.sh QTEST_QEMU_BINARY=./qemu-system-arm QTEST_QEMU_IMG=./qemu-img MALLOC_PERTURB_=106 /private/tmp/nix-build-qemu-8.0.0-rc0.drv-0/qemu-8.0.0-rc0/build/tests/qtest/npcm7xx_watchdog_timer-test --tap -k
 ✀  
stderr:
../tests/qtest/libqtest.c:193: kill_qemu() detected QEMU death from signal 9 (Killed: 9)

(test program exited with status code -6)

TAP parsing error: Too few tests run (expected 15, got 13)


Unknown TAP version. The first line MUST be `TAP version <int>`. Assuming version 12.


259/648 qemu:qtest+qtest-arm / qtest-arm/netdev-socket                                     OK                 5.52s   9 subtests passedassedd

Unknown TAP version. The first line MUST be `TAP version <int>`. Assuming version 12.

260/648 qemu:qtest+qtest-avr / qtest-avr/cdrom-test                                        SKIP               0.02s7500s   9 subtests passed

...


Summary of Failures:

258/648 qemu:qtest+qtest-arm / qtest-arm/npcm7xx_watchdog_timer-test              ERROR             48.08s   killed by signal 6 SIGABRT
344/648 qemu:qtest+qtest-aarch64 / qtest-aarch64/readconfig-test                  TIMEOUT         1502.51s   killed by signal 15 SIGTERM
345/648 qemu:qtest+qtest-alpha / qtest-alpha/readconfig-test                      TIMEOUT         1502.50s   killed by signal 15 SIGTERM
364/648 qemu:qtest+qtest-arm / qtest-arm/readconfig-test                          TIMEOUT         1502.51s   killed by signal 15 SIGTERM
374/648 qemu:qtest+qtest-avr / qtest-avr/readconfig-test                          TIMEOUT         1500.00s   killed by signal 15 SIGTERM
386/648 qemu:qtest+qtest-cris / qtest-cris/readconfig-test                        TIMEOUT         1500.01s   killed by signal 15 SIGTERM
398/648 qemu:qtest+qtest-hppa / qtest-hppa/readconfig-test                        TIMEOUT         1500.02s   killed by signal 15 SIGTERM
410/648 qemu:qtest+qtest-i386 / qtest-i386/readconfig-test                        TIMEOUT         1500.02s   killed by signal 15 SIGTERM
422/648 qemu:qtest+qtest-loongarch64 / qtest-loongarch64/readconfig-test          TIMEOUT         1500.02s   killed by signal 15 SIGTERM
429/648 qemu:qtest+qtest-m68k / qtest-m68k/readconfig-test                        TIMEOUT         1500.00s   killed by signal 15 SIGTERM
436/648 qemu:qtest+qtest-microblaze / qtest-microblaze/readconfig-test            TIMEOUT         1500.00s   killed by signal 15 SIGTERM
449/648 qemu:qtest+qtest-microblazeel / qtest-microblazeel/readconfig-test        TIMEOUT         1500.00s   killed by signal 15 SIGTERM
470/648 qemu:qtest+qtest-mips / qtest-mips/readconfig-test                        TIMEOUT         1500.00s   killed by signal 15 SIGTERM
477/648 qemu:qtest+qtest-mips64 / qtest-mips64/readconfig-test                    TIMEOUT         1500.00s   killed by signal 15 SIGTERM
485/648 qemu:qtest+qtest-mips64el / qtest-mips64el/readconfig-test                TIMEOUT         1500.00s   killed by signal 15 SIGTERM
492/648 qemu:qtest+qtest-mipsel / qtest-mipsel/readconfig-test                    TIMEOUT         1500.00s   killed by signal 15 SIGTERM
505/648 qemu:qtest+qtest-nios2 / qtest-nios2/readconfig-test                      TIMEOUT         1500.01s   killed by signal 15 SIGTERM
514/648 qemu:qtest+qtest-or1k / qtest-or1k/readconfig-test                        TIMEOUT         1500.04s   killed by signal 15 SIGTERM
522/648 qemu:qtest+qtest-ppc / qtest-ppc/readconfig-test                          TIMEOUT         1500.04s   killed by signal 15 SIGTERM
533/648 qemu:qtest+qtest-ppc64 / qtest-ppc64/readconfig-test                      TIMEOUT         1500.03s   killed by signal 15 SIGTERM
544/648 qemu:qtest+qtest-riscv32 / qtest-riscv32/readconfig-test                  TIMEOUT         1500.03s   killed by signal 15 SIGTERM
551/648 qemu:qtest+qtest-riscv64 / qtest-riscv64/readconfig-test                  TIMEOUT         1500.04s   killed by signal 15 SIGTERM
605/648 qemu:qtest+qtest-rx / qtest-rx/readconfig-test                            TIMEOUT         1500.04s   killed by signal 15 SIGTERM
612/648 qemu:qtest+qtest-s390x / qtest-s390x/readconfig-test                      TIMEOUT         1500.04s   killed by signal 15 SIGTERM
619/648 qemu:qtest+qtest-sh4 / qtest-sh4/readconfig-test                          TIMEOUT         1500.04s   killed by signal 15 SIGTERM
621/648 qemu:qtest+qtest-sh4eb / qtest-sh4eb/readconfig-test                      TIMEOUT         1500.00s   killed by signal 15 SIGTERM
622/648 qemu:qtest+qtest-sparc / qtest-sparc/readconfig-test                      TIMEOUT         1500.00s   killed by signal 15 SIGTERM
623/648 qemu:qtest+qtest-sparc64 / qtest-sparc64/readconfig-test                  TIMEOUT         1500.00s   killed by signal 15 SIGTERM
624/648 qemu:qtest+qtest-tricore / qtest-tricore/readconfig-test                  TIMEOUT         1500.00s   killed by signal 15 SIGTERM
625/648 qemu:qtest+qtest-x86_64 / qtest-x86_64/readconfig-test                    TIMEOUT         1500.00s   killed by signal 15 SIGTERM
626/648 qemu:qtest+qtest-xtensa / qtest-xtensa/readconfig-test                    TIMEOUT         1500.00s   killed by signal 15 SIGTERM
627/648 qemu:qtest+qtest-xtensaeb / qtest-xtensaeb/readconfig-test                TIMEOUT         1500.00s   killed by signal 15 SIGTERM

Ok:                 550 
Expected Fail:      0   
Fail:               1   
Unexpected Pass:    0   
Skipped:            66  
Timeout:            31  

Full log written to /private/tmp/nix-build-qemu-8.0.0-rc0.drv-0/qemu-8.0.0-rc0/build/meson-logs/testlog.txt
FAILED: meson-internal__test 
/nix/store/1vbh9iwp07ax3y5arpqf7llx12bwpv0h-meson-1.0.0/bin/meson test --no-rebuild --no-stdsplit --print-errorlogs
ninja: build stopped: subcommand failed.
```
