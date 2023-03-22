From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: 7.2.0 -> 8.0.0
Date: Wed, 22 Mar 2023 20:16:57 +0000
Message-ID: <221547.c1480206088@nixpkgs.nixlore.dev>
In-Reply-To: <221547@nixpkgs.nixlore.dev>
References: <221547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221547#issuecomment-1480206088
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Test results on aarch64-darwin using rc1 (by rebuilding source per your bisect instructions, not based on the latest force-push)
```
Summary of Failures:

344/648 qemu:qtest+qtest-aarch64 / qtest-aarch64/readconfig-test                  TIMEOUT         1500.00s   killed by signal 15 SIGTERM
353/648 qemu:qtest+qtest-alpha / qtest-alpha/readconfig-test                      TIMEOUT         1500.00s   killed by signal 15 SIGTERM
364/648 qemu:qtest+qtest-arm / qtest-arm/readconfig-test                          TIMEOUT         1500.01s   killed by signal 15 SIGTERM
374/648 qemu:qtest+qtest-avr / qtest-avr/readconfig-test                          TIMEOUT         1500.00s   killed by signal 15 SIGTERM
386/648 qemu:qtest+qtest-cris / qtest-cris/readconfig-test                        TIMEOUT         1500.00s   killed by signal 15 SIGTERM
398/648 qemu:qtest+qtest-hppa / qtest-hppa/readconfig-test                        TIMEOUT         1500.00s   killed by signal 15 SIGTERM
410/648 qemu:qtest+qtest-i386 / qtest-i386/readconfig-test                        TIMEOUT         1499.99s   killed by signal 15 SIGTERM
422/648 qemu:qtest+qtest-loongarch64 / qtest-loongarch64/readconfig-test          TIMEOUT         1500.00s   killed by signal 15 SIGTERM
429/648 qemu:qtest+qtest-m68k / qtest-m68k/readconfig-test                        TIMEOUT         1500.01s   killed by signal 15 SIGTERM
436/648 qemu:qtest+qtest-microblaze / qtest-microblaze/readconfig-test            TIMEOUT         1500.00s   killed by signal 15 SIGTERM
449/648 qemu:qtest+qtest-microblazeel / qtest-microblazeel/readconfig-test        TIMEOUT         1500.01s   killed by signal 15 SIGTERM
471/648 qemu:qtest+qtest-mips / qtest-mips/readconfig-test                        TIMEOUT         1500.00s   killed by signal 15 SIGTERM
478/648 qemu:qtest+qtest-mips64 / qtest-mips64/readconfig-test                    TIMEOUT         1500.00s   killed by signal 15 SIGTERM
485/648 qemu:qtest+qtest-mips64el / qtest-mips64el/readconfig-test                TIMEOUT         1500.00s   killed by signal 15 SIGTERM
492/648 qemu:qtest+qtest-mipsel / qtest-mipsel/readconfig-test                    TIMEOUT         1500.01s   killed by signal 15 SIGTERM
505/648 qemu:qtest+qtest-nios2 / qtest-nios2/readconfig-test                      TIMEOUT         1500.00s   killed by signal 15 SIGTERM
514/648 qemu:qtest+qtest-or1k / qtest-or1k/readconfig-test                        TIMEOUT         1500.03s   killed by signal 15 SIGTERM
522/648 qemu:qtest+qtest-ppc / qtest-ppc/readconfig-test                          TIMEOUT         1500.03s   killed by signal 15 SIGTERM
533/648 qemu:qtest+qtest-ppc64 / qtest-ppc64/readconfig-test                      TIMEOUT         1500.03s   killed by signal 15 SIGTERM
544/648 qemu:qtest+qtest-riscv32 / qtest-riscv32/readconfig-test                  TIMEOUT         1500.12s   killed by signal 15 SIGTERM
551/648 qemu:qtest+qtest-riscv64 / qtest-riscv64/readconfig-test                  TIMEOUT         1500.03s   killed by signal 15 SIGTERM
581/648 qemu:qtest+qtest-rx / qtest-rx/readconfig-test                            TIMEOUT         1500.03s   killed by signal 15 SIGTERM
612/648 qemu:qtest+qtest-s390x / qtest-s390x/readconfig-test                      TIMEOUT         1500.03s   killed by signal 15 SIGTERM
619/648 qemu:qtest+qtest-sh4 / qtest-sh4/readconfig-test                          TIMEOUT         1500.03s   killed by signal 15 SIGTERM
621/648 qemu:qtest+qtest-sh4eb / qtest-sh4eb/readconfig-test                      TIMEOUT         1500.04s   killed by signal 15 SIGTERM
622/648 qemu:qtest+qtest-sparc / qtest-sparc/readconfig-test                      TIMEOUT         1500.04s   killed by signal 15 SIGTERM
623/648 qemu:qtest+qtest-sparc64 / qtest-sparc64/readconfig-test                  TIMEOUT         1500.04s   killed by signal 15 SIGTERM
624/648 qemu:qtest+qtest-tricore / qtest-tricore/readconfig-test                  TIMEOUT         1500.03s   killed by signal 15 SIGTERM
625/648 qemu:qtest+qtest-x86_64 / qtest-x86_64/readconfig-test                    TIMEOUT         1500.03s   killed by signal 15 SIGTERM
626/648 qemu:qtest+qtest-xtensa / qtest-xtensa/readconfig-test                    TIMEOUT         1500.03s   killed by signal 15 SIGTERM
627/648 qemu:qtest+qtest-xtensaeb / qtest-xtensaeb/readconfig-test                TIMEOUT         1500.03s   killed by signal 15 SIGTERM

Ok:                 551 
Expected Fail:      0   
Fail:               0   
Unexpected Pass:    0   
Skipped:            66  
Timeout:            31  

Full log written to /private/tmp/nix-build-qemu-8.0.0-rc0.drv-6/build/meson-logs/testlog.txt
FAILED: meson-internal__test 
/nix/store/1vbh9iwp07ax3y5arpqf7llx12bwpv0h-meson-1.0.0/bin/meson test --no-rebuild --no-stdsplit --print-errorlogs
ninja: build stopped: subcommand failed.
error: builder for '/nix/store/y8b50vcl07p3zkgrlk8dyq2kfi0qb8p3-qemu-8.0.0-rc0.drv' failed with exit code 1;
```
