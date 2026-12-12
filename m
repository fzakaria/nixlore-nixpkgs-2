From: "sadorowo" <sadorowo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/minecraft-server: systemd hardening may be too restrictive
Date: Sat, 12 Dec 2026 19:14:48 +0000
Message-ID: <601486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/601486
X-GitHub-Login: sadorowo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Describe the bug

Today I've updated my server to the latest `nixos-unstable`. After updating, there's an issue with my Minecraft server - it is constantly crashing:
```log
Process 852400 (java) of user 988 dumped core.

Module libgcc_s.so.1 without build-id.
Module libstdc++.so.6 without build-id.
Module libz.so.1 without build-id.
Stack trace of thread 853531:
#0  0x00007b5905d1585b fchown (libc.so.6 + 0x11585b)
#1  0x00007b58fbff2cb9 Java_sun_nio_fs_UnixNativeDispatcher_fchown0 (libnio.so + 0xfcb9)
#2  0x00007b58eb943f85 n/a (n/a + 0x0)
#3  0x00007b58eb93f438 n/a (n/a + 0x0)
#4  0x00007b58eb93f438 n/a (n/a + 0x0)
#5  0x00007b58eb93f438 n/a (n/a + 0x0)
#6  0x00007b58eb93f438 n/a (n/a + 0x0)
#7  0x00007b58eb93f438 n/a (n/a + 0x0)
#8  0x00007b58eb93f5d2 n/a (n/a + 0x0)
#9  0x00007b58eb93f5d2 n/a (n/a + 0x0)
#10 0x00007b58eb93f5d2 n/a (n/a + 0x0)
#11 0x00007b58eb93fad0 n/a (n/a + 0x0)
#12 0x00007b58eb93f438 n/a (n/a + 0x0)
#13 0x00007b58eb93f438 n/a (n/a + 0x0)
#14 0x00007b58eb93f5d2 n/a (n/a + 0x0)
#15 0x00007b58eb93f5d2 n/a (n/a + 0x0)
#16 0x00007b58eb93f5d2 n/a (n/a + 0x0)
#17 0x00007b58eb93f580 n/a (n/a + 0x0)
#18 0x00007b58eb93f438 n/a (n/a + 0x0)
#19 0x00007b58eb93f438 n/a (n/a + 0x0)
#20 0x00007b58eb93f936 n/a (n/a + 0x0)
#21 0x00007b58eb93f438 n/a (n/a + 0x0)
#22 0x00007b58eb937fa6 n/a (n/a + 0x0)
#23 0x00007b5904cc011b _ZN9JavaCalls11call_helperEP9JavaValueRK12methodHandleP17JavaCallArgumentsP10JavaThread (libjvm.so + 0xac011b)
#24 0x00007b5904cc1cbb _ZN9JavaCalls12call_virtualEP9JavaValue6HandleP5KlassP6SymbolS6_P10JavaThread (libjvm.so + 0xac1cbb)
#25 0x00007b5904dbcce6 _ZL12thread_entryP10JavaThreadS0_ (libjvm.so + 0xbbcce6)
#26 0x00007b5904cda985 _ZN10JavaThread17thread_main_innerEv.part.0 (libjvm.so + 0xada985)
#27 0x00007b59054693d7 _ZN6Thread8call_runEv (libjvm.so + 0x12693d7)
#28 0x00007b590514c0a2 _ZL19thread_native_entryP6Thread (libjvm.so + 0xf4c0a2)
#29 0x00007b5905c9f751 start_thread (libc.so.6 + 0x9f751)
#30 0x00007b5905d2b814 __clone (libc.so.6 + 0x12b814)
```

I am using PaperMC 26.3 and I haven't increased Paper version before upgrade.
I've worked around this by setting:
```nix
systemd.services.minecraft-server.serviceConfig.SystemCallErrorNumber = "EPERM";
```

### Steps to reproduce

1. Enable `services.minecraft-server`, configure it [like this] and change package to `papermcServers.papermc-26_3`
2. Rebuild
3. Notice that `minecraft-server` systemd unit has failed

[like this]: https://git.sador.me/sadorowo/nixos/src/commit/62d0569a2aa54846180d744b1ace79a724139c5a/hosts/thor/services/minecraft/default.nix

### Expected behaviour

Minecraft server should start without errors.

### Screenshots

_No response_

### Relevant log output

```console
gru 12 19:28:11 thor minecraft-server[852400]: [19:28:11 INFO]: [ca.spottedleaf.moonrise.common.util.FMA] FMA supported: true for Linux platform with feature flag: flags                : fpu vme de pse tsc msr pae mce cx8 apic sep mtrr pge mca cmov pat pse36 clflush dts acpi mmx fxsr sse sse2 ss ht tm pbe syscall nx pdpe1gb rdtscp lm constant_tsc arch_perfmon pebs bts rep_good nopl xtopology nonstop_tsc cpuid aperfmperf pni pclmulqdq dtes64 monitor ds_cpl vmx smx est tm2 ssse3 sdbg fma cx16 xtpr pdcm pcid sse4_1 sse4_2 x2apic movbe popcnt tsc_deadline_timer aes xsave avx f16c rdrand lahf_lm abm cpuid_fault pti ssbd ibrs ibpb stibp tpr_shadow flexpriority ept vpid ept_ad fsgsbase tsc_adjust bmi1 avx2 smep bmi2 erms invpcid xsaveopt dtherm ida arat pln pts vnmi md_clear flush_l1d
gru 12 19:28:11 thor minecraft-server[852400]: [19:28:11 INFO]: [MoonriseCommon] Paper is using 1 worker threads, 1 I/O threads
gru 12 19:29:18 thor systemd-coredump[853545]: [🡕] Process 852400 (java) of user 988 dumped core.

                                               Module libgcc_s.so.1 without build-id.
                                               Module libstdc++.so.6 without build-id.
                                               Module libz.so.1 without build-id.
                                               Stack trace of thread 853531:
                                               #0  0x00007b5905d1585b fchown (libc.so.6 + 0x11585b)
                                               #1  0x00007b58fbff2cb9 Java_sun_nio_fs_UnixNativeDispatcher_fchown0 (libnio.so + 0xfcb9)
                                               #2  0x00007b58eb943f85 n/a (n/a + 0x0)
                                               #3  0x00007b58eb93f438 n/a (n/a + 0x0)
                                               #4  0x00007b58eb93f438 n/a (n/a + 0x0)
                                               #5  0x00007b58eb93f438 n/a (n/a + 0x0)
                                               #6  0x00007b58eb93f438 n/a (n/a + 0x0)
                                               #7  0x00007b58eb93f438 n/a (n/a + 0x0)
                                               #8  0x00007b58eb93f5d2 n/a (n/a + 0x0)
                                               #9  0x00007b58eb93f5d2 n/a (n/a + 0x0)
                                               #10 0x00007b58eb93f5d2 n/a (n/a + 0x0)
                                               #11 0x00007b58eb93fad0 n/a (n/a + 0x0)
                                               #12 0x00007b58eb93f438 n/a (n/a + 0x0)
                                               #13 0x00007b58eb93f438 n/a (n/a + 0x0)
                                               #14 0x00007b58eb93f5d2 n/a (n/a + 0x0)
                                               #15 0x00007b58eb93f5d2 n/a (n/a + 0x0)
                                               #16 0x00007b58eb93f5d2 n/a (n/a + 0x0)
                                               #17 0x00007b58eb93f580 n/a (n/a + 0x0)
                                               #18 0x00007b58eb93f438 n/a (n/a + 0x0)
                                               #19 0x00007b58eb93f438 n/a (n/a + 0x0)
                                               #20 0x00007b58eb93f936 n/a (n/a + 0x0)
                                               #21 0x00007b58eb93f438 n/a (n/a + 0x0)
                                               #22 0x00007b58eb937fa6 n/a (n/a + 0x0)
                                               #23 0x00007b5904cc011b _ZN9JavaCalls11call_helperEP9JavaValueRK12methodHandleP17JavaCallArgumentsP10JavaThread (libjvm.so + 0xac011b)
                                               #24 0x00007b5904cc1cbb _ZN9JavaCalls12call_virtualEP9JavaValue6HandleP5KlassP6SymbolS6_P10JavaThread (libjvm.so + 0xac1cbb)
                                               #25 0x00007b5904dbcce6 _ZL12thread_entryP10JavaThreadS0_ (libjvm.so + 0xbbcce6)
                                               #26 0x00007b5904cda985 _ZN10JavaThread17thread_main_innerEv.part.0 (libjvm.so + 0xada985)
                                               #27 0x00007b59054693d7 _ZN6Thread8call_runEv (libjvm.so + 0x12693d7)
                                               #28 0x00007b590514c0a2 _ZL19thread_native_entryP6Thread (libjvm.so + 0xf4c0a2)
                                               #29 0x00007b5905c9f751 start_thread (libc.so.6 + 0x9f751)
                                               #30 0x00007b5905d2b814 __clone (libc.so.6 + 0x12b814)

                                               Stack trace of thread 852470:
                                               #0  0x00007b5905ca8472 __syscall_cancel_arch (libc.so.6 + 0xa8472)
                                               #1  0x00007b5905c9bf69 __GI___futex_abstimed_wait_cancelable64 (libc.so.6 + 0x9bf69)
                                               #2  0x00007b5905c9edf2 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x9edf2)
                                               #3  0x00007b590515921e _ZN15PlatformMonitor4waitEm (libjvm.so + 0xf5921e)
                                               #4  0x00007b59050e9b38 _ZN7Monitor28wait_without_safepoint_checkEm (libjvm.so + 0xee9b38)
                                               #5  0x00007b5904be4208 _ZN15G1ServiceThread13wait_for_taskEv (libjvm.so + 0x9e4208)
                                               #6  0x00007b5904be4623 _ZN15G1ServiceThread11run_serviceEv (libjvm.so + 0x9e4623)
                                               #7  0x00007b59049cec8c _ZN18ConcurrentGCThread3runEv (libjvm.so + 0x7cec8c)
                                               #8  0x00007b59054693d7 _ZN6Thread8call_runEv (libjvm.so + 0x12693d7)
                                               #9  0x00007b590514c0a2 _ZL19thread_native_entryP6Thread (libjvm.so + 0xf4c0a2)
                                               #10 0x00007b5905c9f751 start_thread (libc.so.6 + 0x9f751)
                                               #11 0x00007b5905d2b814 __clone (libc.so.6 + 0x12b814)

                                               Stack trace of thread 852476:
                                               #0  0x00007b5905ca8472 __syscall_cancel_arch (libc.so.6 + 0xa8472)
                                               #1  0x00007b5905c9bf69 __GI___futex_abstimed_wait_cancelable64 (libc.so.6 + 0x9bf69)
                                               #2  0x00007b5905c9ebd4 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9ebd4)
                                               #3  0x00007b590515926c _ZN15PlatformMonitor4waitEm (libjvm.so + 0xf5926c)
                                               #4  0x00007b59050e9b38 _ZN7Monitor28wait_without_safepoint_checkEm (libjvm.so + 0xee9b38)
                                               #5  0x00007b590551e585 _ZN8VMThread18wait_for_operationEv (libjvm.so + 0x131e585)
                                               #6  0x00007b590551eff8 _ZN8VMThread3runEv (libjvm.so + 0x131eff8)
                                               #7  0x00007b59054693d7 _ZN6Thread8call_runEv (libjvm.so + 0x12693d7)
                                               #8  0x00007b590514c0a2 _ZL19thread_native_entryP6Thread (libjvm.so + 0xf4c0a2)
                                               #9  0x00007b5905c9f751 start_thread (libc.so.6 + 0x9f751)
                                               #10 0x00007b5905d2b814 __clone (libc.so.6 + 0x12b814)

                                               Stack trace of thread 852469:
                                               #0  0x00007b5905ca8472 __syscall_cancel_arch (libc.so.6 + 0xa8472)
                                               #1  0x00007b5905c9bf69 __GI___futex_abstimed_wait_cancelable64 (libc.so.6 + 0x9bf69)
                                               #2  0x00007b5905c9edf2 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x9edf2)
                                               #3  0x00007b590515921e _ZN15PlatformMonitor4waitEm (libjvm.so + 0xf5921e)
                                               #4  0x00007b59050e9b38 _ZN7Monitor28wait_without_safepoint_checkEm (libjvm.so + 0xee9b38)
                                               #5  0x00007b5904b73aff _ZN24G1ConcurrentRefineThread11run_serviceEv (libjvm.so + 0x973aff)
                                               #6  0x00007b59049cec8c _ZN18ConcurrentGCThread3runEv (libjvm.so + 0x7cec8c)
                                               #7  0x00007b59054693d7 _ZN6Thread8call_runEv (libjvm.so + 0x12693d7)
                                               #8  0x00007b590514c0a2 _ZL19thread_native_entryP6Thread (libjvm.so + 0xf4c0a2)
                                               #9  0x00007b5905c9f751 start_thread (libc.so.6 + 0x9f751)
                                               #10 0x00007b5905d2b814 __clone (libc.so.6 + 0x12b814)

                                               Stack trace of thread 853315:
                                               #0  0x00007b5905ca8472 __syscall_cancel_arch (libc.so.6 + 0xa8472)
                                               #1  0x00007b5905c9bf69 __GI___futex_abstimed_wait_cancelable64 (libc.so.6 + 0x9bf69)
                                               #2  0x00007b5905c9edf2 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x9edf2)
                                               #3  0x00007b5905158e43 _ZN6Parker4parkEbl (libjvm.so + 0xf58e43)
                                               #4  0x00007b59054b1ace Unsafe_Park (libjvm.so + 0x12b1ace)
                                               #5  0x00007b58eb943f85 n/a (n/a + 0x0)
                                               #6  0x00007b58eb93f438 n/a (n/a + 0x0)
                                               #7  0x00007b58eb93f438 n/a (n/a + 0x0)
                                               #8  0x00007b58eb93fa2c n/a (n/a + 0x0)
                                               #9  0x00007b58eb93f5d2 n/a (n/a + 0x0)
                                               #10 0x00007b58eb93fad0 n/a (n/a + 0x0)
                                               #11 0x00007b58eb93f5d2 n/a (n/a + 0x0)
                                               #12 0x00007b58eb93f438 n/a (n/a + 0x0)
                                               #13 0x00007b58eb93f936 n/a (n/a + 0x0)
                                               #14 0x00007b58eb93f438 n/a (n/a + 0x0)
                                               #15 0x00007b58eb937fa6 n/a (n/a + 0x0)
                                               #16 0x00007b5904cc011b _ZN9JavaCalls11call_helperEP9JavaValueRK12methodHandleP17JavaCallArgumentsP10JavaThread (libjvm.so + 0xac011b)
                                               #17 0x00007b5904cc1cbb _ZN9JavaCalls12call_virtualEP9JavaValue6HandleP5KlassP6SymbolS6_P10JavaThread (libjvm.so + 0xac1cbb)
                                               #18 0x00007b5904dbcce6 _ZL12thread_entryP10JavaThreadS0_ (libjvm.so + 0xbbcce6)
                                               #19 0x00007b5904cda985 _ZN10JavaThread17thread_main_innerEv.part.0 (libjvm.so + 0xada985)
                                               #20 0x00007b59054693d7 _ZN6Thread8call_runEv (libjvm.so + 0x12693d7)
                                               #21 0x00007b590514c0a2 _ZL19thread_native_entryP6Thread (libjvm.so + 0xf4c0a2)
                                               #22 0x00007b5905c9f751 start_thread (libc.so.6 + 0x9f751)
                                               #23 0x00007b5905d2b814 __clone (libc.so.6 + 0x12b814)

                                               Stack trace of thread 852478:
                                               #0  0x00007b5905ca8472 __syscall_cancel_arch (libc.so.6 + 0xa8472)
                                               #1  0x00007b5905c9bf69 __GI___futex_abstimed_wait_cancelable64 (libc.so.6 + 0x9bf69)
                                               #2  0x00007b5905c9ebd4 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9ebd4)
                                               #3  0x00007b590515897d _ZN13PlatformEvent4parkEv (libjvm.so + 0xf5897d)
                                               #4  0x00007b590511cde9 _ZN13ObjectMonitor4waitElbP10JavaThread (libjvm.so + 0xf1cde9)
                                               #5  0x00007b590541a80d _ZN18ObjectSynchronizer4waitE6HandlelP10JavaThread (libjvm.so + 0x121a80d)
                                               #6  0x00007b5904dc1740 JVM_MonitorWait (libjvm.so + 0xbc1740)
                                               #7  0x00007b58eb943f85 n/a (n/a + 0x0)
                                               #8  0x00007b58eb93f438 n/a (n/a + 0x0)
                                               #9  0x00007b58eb93f438 n/a (n/a + 0x0)
                                               #10 0x00007b58eb93f438 n/a (n/a + 0x0)
                                               #11 0x00007b58eb93f5d2 n/a (n/a + 0x0)
                                               #12 0x00007b58eb93f5d2 n/a (n/a + 0x0)
                                               #13 0x00007b58eb937fa6 n/a (n/a + 0x0)
                                               #14 0x00007b5904cc011b _ZN9JavaCalls11call_helperEP9JavaValueRK12methodHandleP17JavaCallArgumentsP10JavaThread (libjvm.so + 0xac011b)
                                               #15 0x00007b5904cc1cbb _ZN9JavaCalls12call_virtualEP9JavaValue6HandleP5KlassP6SymbolS6_P10JavaThread (libjvm.so + 0xac1cbb)
                                               #16 0x00007b5904dbcce6 _ZL12thread_entryP10JavaThreadS0_ (libjvm.so + 0xbbcce6)
                                               #17 0x00007b5904cda985 _ZN10JavaThread17thread_main_innerEv.part.0 (libjvm.so + 0xada985)
                                               #18 0x00007b59054693d7 _ZN6Thread8call_runEv (libjvm.so + 0x12693d7)
                                               #19 0x00007b590514c0a2 _ZL19thread_native_entryP6Thread (libjvm.so + 0xf4c0a2)
                                               #20 0x00007b5905c9f751 start_thread (libc.so.6 + 0x9f751)
                                               #21 0x00007b5905d2b814 __clone (libc.so.6 + 0x12b814)

                                               Stack trace of thread 853254:
                                               #0  0x00007b5905ca8472 __syscall_cancel_arch (libc.so.6 + 0xa8472)
                                               #1  0x00007b5905c9bf69 __GI___futex_abstimed_wait_cancelable64 (libc.so.6 + 0x9bf69)
                                               #2  0x00007b5905c9edf2 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x9edf2)
                                               #3  0x00007b5905158b60 _ZN13PlatformEvent10park_nanosEl (libjvm.so + 0xf58b60)
                                               #4  0x00007b5904ce09b4 _ZN10JavaThread11sleep_nanosEl (libjvm.so + 0xae09b4)
                                               #5  0x00007b5904dbe997 JVM_SleepNanos (libjvm.so + 0xbbe997)
                                               #6  0x00007b58eb943f85 n/a (n/a + 0x0)
                                               #7  0x00007b58eb93f438 n/a (n/a + 0x0)
                                               #8  0x00007b58eb93f438 n/a (n/a + 0x0)
                                               #9  0x00007b58eb93f438 n/a (n/a + 0x0)
                                               #10 0x00007b58eb937fa6 n/a (n/a + 0x0)
                                               #11 0x00007b5904cc011b _ZN9JavaCalls11call_helperEP9JavaValueRK12methodHandleP17JavaCallArgumentsP10JavaThread (libjvm.so + 0xac011b)
                                               #12 0x00007b5904cc1cbb _ZN9JavaCalls12call_virtualEP9JavaValue6HandleP5KlassP6SymbolS6_P10JavaThread (libjvm.so + 0xac1cbb)
                                               #13 0x00007b5904dbcce6 _ZL12thread_entryP10JavaThreadS0_ (libjvm.so + 0xbbcce6)
                                               #14 0x00007b5904cda985 _ZN10JavaThread17thread_main_innerEv.part.0 (libjvm.so + 0xada985)
                                               #15 0x00007b59054693d7 _ZN6Thread8call_runEv (libjvm.so + 0x12693d7)
                                               #16 0x00007b590514c0a2 _ZL19thread_native_entryP6Thread (libjvm.so + 0xf4c0a2)
                                               #17 0x00007b5905c9f751 start_thread (libc.so.6 + 0x9f751)
                                               #18 0x00007b5905d2b814 __clone (libc.so.6 + 0x12b814)

                                               Stack trace of thread 852769:
                                               #0  0x00007b5905ca8472 __syscall_cancel_arch (libc.so.6 + 0xa8472)
                                               #1  0x00007b5905c9bf69 __GI___futex_abstimed_wait_cancelable64 (libc.so.6 + 0x9bf69)
                                               #2  0x00007b5905c9ebd4 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9ebd4)
                                               #3  0x00007b5905158f15 _ZN6Parker4parkEbl (libjvm.so + 0xf58f15)
                                               #4  0x00007b59054b1ace Unsafe_Park (libjvm.so + 0x12b1ace)
                                               #5  0x00007b58eb943f85 n/a (n/a + 0x0)
                                               #6  0x00007b58eb93f438 n/a (n/a + 0x0)
                                               #7  0x00007b58eb93f438 n/a (n/a + 0x0)
                                               #8  0x00007b58eb93fa7e n/a (n/a + 0x0)
                                               #9  0x00007b58eb93f438 n/a (n/a + 0x0)
                                               #10 0x00007b58eb93f438 n/a (n/a + 0x0)
                                               #11 0x00007b58eb93f936 n/a (n/a + 0x0)
                                               #12 0x00007b58eb93fad0 n/a (n/a + 0x0)
                                               #13 0x00007b58eb93f438 n/a (n/a + 0x0)
                                               #14 0x00007b58eb937fa6 n/a (n/a + 0x0)
                                               #15 0x00007b5904cc011b _ZN9JavaCalls11call_helperEP9JavaValueRK12methodHandleP17JavaCallArgumentsP10JavaThread (libjvm.so + 0xac011b)
                                               #16 0x00007b5904cc1cbb _ZN9JavaCalls12call_virtualEP9JavaValue6HandleP5KlassP6SymbolS6_P10JavaThread (libjvm.so + 0xac1cbb)
                                               #17 0x00007b5904dbcce6 _ZL12thread_entryP10JavaThreadS0_ (libjvm.so + 0xbbcce6)
                                               #18 0x00007b5904cda985 _ZN10JavaThread17thread_main_innerEv.part.0 (libjvm.so + 0xada985)
                                               #19 0x00007b59054693d7 _ZN6Thread8call_runEv (libjvm.so + 0x12693d7)
                                               #20 0x00007b590514c0a2 _ZL19thread_native_entryP6Thread (libjvm.so + 0xf4c0a2)
                                               #21 0x00007b5905c9f751 start_thread (libc.so.6 + 0x9f751)
                                               #22 0x00007b5905d2b814 __clone (libc.so.6 + 0x12b814)

                                               Stack trace of thread 853533:
                                               #0  0x00007b5905ca8472 __syscall_cancel_arch (libc.so.6 + 0xa8472)
                                               #1  0x00007b5905c9bf69 __GI___futex_abstimed_wait_cancelable64 (libc.so.6 + 0x9bf69)
                                               #2  0x00007b5905c9edf2 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x9edf2)
                                               #3  0x00007b5905158e43 _ZN6Parker4parkEbl (libjvm.so + 0xf58e43)
                                               #4  0x00007b59054b1ace Unsafe_Park (libjvm.so + 0x12b1ace)
                                               #5  0x00007b58eb943f85 n/a (n/a + 0x0)
                                               #6  0x00007b58eb93f438 n/a (n/a + 0x0)
                                               #7  0x00007b58eb93f438 n/a (n/a + 0x0)
                                               #8  0x00007b58eb93f5d2 n/a (n/a + 0x0)
                                               #9  0x00007b58eb93f5d2 n/a (n/a + 0x0)
                                               #10 0x00007b58eb93f5d2 n/a (n/a + 0x0)
                                               #11 0x00007b58eb93fad0 n/a (n/a + 0x0)
                                               #12 0x00007b58eb93f5d2 n/a (n/a + 0x0)
                                               #13 0x00007b58eb93f438 n/a (n/a + 0x0)
                                               #14 0x00007b58eb93f936 n/a (n/a + 0x0)
                                               #15 0x00007b58eb93f438 n/a (n/a + 0x0)
                                               #16 0x00007b58eb937fa6 n/a (n/a + 0x0)
                                               #17 0x00007b5904cc011b _ZN9JavaCalls11call_helperEP9JavaValueRK12methodHandleP17JavaCallArgumentsP10JavaThread (libjvm.so + 0xac011b)
                                               #18 0x00007b5904cc1cbb _ZN9JavaCalls12call_virtualEP9JavaValue6HandleP5KlassP6SymbolS6_P10JavaThread (libjvm.so + 0xac1cbb)
                                               #19 0x00007b5904dbcce6 _ZL12thread_entryP10JavaThreadS0_ (libjvm.so + 0xbbcce6)
                                               #20 0x00007b5904cda985 _ZN10JavaThread17thread_main_innerEv.part.0 (libjvm.so + 0xada985)
                                               #21 0x00007b59054693d7 _ZN6Thread8call_runEv (libjvm.so + 0x12693d7)
                                               #22 0x00007b590514c0a2 _ZL19thread_native_entryP6Thread (libjvm.so + 0xf4c0a2)
                                               #23 0x00007b5905c9f751 start_thread (libc.so.6 + 0x9f751)
                                               #24 0x00007b5905d2b814 __clone (libc.so.6 + 0x12b814)

                                               Stack trace of thread 853324:
                                               #0  0x00007b5905ca8472 __syscall_cancel_arch (libc.so.6 + 0xa8472)
                                               #1  0x00007b5905c9bf69 __GI___futex_abstimed_wait_cancelable64 (libc.so.6 + 0x9bf69)
                                               #2  0x00007b5905c9edf2 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x9edf2)
                                               #3  0x00007b5905158e43 _ZN6Parker4parkEbl (libjvm.so + 0xf58e43)
                                               #4  0x00007b59054b1ace Unsafe_Park (libjvm.so + 0x12b1ace)
                                               #5  0x00007b58eb943f85 n/a (n/a + 0x0)
                                               #6  0x00007b58eb93f438 n/a (n/a + 0x0)
                                               #7  0x00007b58eb93f580 n/a (n/a + 0x0)
                                               #8  0x00007b58eb93f580 n/a (n/a + 0x0)
                                               #9  0x00007b58eb93f438 n/a (n/a + 0x0)
                                               #10 0x00007b58eb937fa6 n/a (n/a + 0x0)
                                               #11 0x00007b5904cc011b _ZN9JavaCalls11call_helperEP9JavaValueRK12methodHandleP17JavaCallArgumentsP10JavaThread (libjvm.so + 0xac011b)
                                               #12 0x00007b5904cc1cbb _ZN9JavaCalls12call_virtualEP9JavaValue6HandleP5KlassP6SymbolS6_P10JavaThread (libjvm.so + 0xac1cbb)
                                               #13 0x00007b5904dbcce6 _ZL12thread_entryP10JavaThreadS0_ (libjvm.so + 0xbbcce6)
                                               #14 0x00007b5904cda985 _ZN10JavaThread17thread_main_innerEv.part.0 (libjvm.so + 0xada985)
                                               #15 0x00007b59054693d7 _ZN6Thread8call_runEv (libjvm.so + 0x12693d7)
                                               #16 0x00007b590514c0a2 _ZL19thread_native_entryP6Thread (libjvm.so + 0xf4c0a2)
                                               #17 0x00007b5905c9f751 start_thread (libc.so.6 + 0x9f751)
                                               #18 0x00007b5905d2b814 __clone (libc.so.6 + 0x12b814)

                                               Stack trace of thread 853536:
                                               #0  0x00007b5905ca8472 __syscall_cancel_arch (libc.so.6 + 0xa8472)
                                               #1  0x00007b5905c9bf69 __GI___futex_abstimed_wait_cancelable64 (libc.so.6 + 0x9bf69)
                                               #2  0x00007b5905c9ebd4 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9ebd4)
                                               #3  0x00007b590515897d _ZN13PlatformEvent4parkEv (libjvm.so + 0xf5897d)
                                               #4  0x00007b590511cde9 _ZN13ObjectMonitor4waitElbP10JavaThread (libjvm.so + 0xf1cde9)
                                               #5  0x00007b590541a80d _ZN18ObjectSynchronizer4waitE6HandlelP10JavaThread (libjvm.so + 0x121a80d)
                                               #6  0x00007b5904dc1740 JVM_MonitorWait (libjvm.so + 0xbc1740)
                                               #7  0x00007b58eb943f85 n/a (n/a + 0x0)
                                               #8  0x00007b58eb93f438 n/a (n/a + 0x0)
                                               #9  0x00007b58eb93f438 n/a (n/a + 0x0)
                                               #10 0x00007b58eb93f438 n/a (n/a + 0x0)
                                               #11 0x00007b58eb93f5d2 n/a (n/a + 0x0)
                                               #12 0x00007b58eb93f5d2 n/a (n/a + 0x0)
                                               #13 0x00007b58eb93f936 n/a (n/a + 0x0)
                                               #14 0x00007b58eb93f438 n/a (n/a + 0x0)
                                               #15 0x00007b58eb937fa6 n/a (n/a + 0x0)
                                               #16 0x00007b5904cc011b _ZN9JavaCalls11call_helperEP9JavaValueRK12methodHandleP17JavaCallArgumentsP10JavaThread (libjvm.so + 0xac011b)
                                               #17 0x00007b5904cc1cbb _ZN9JavaCalls12call_virtualEP9JavaValue6HandleP5KlassP6SymbolS6_P10JavaThread (libjvm.so + 0xac1cbb)
                                               #18 0x00007b5904dbcce6 _ZL12thread_entryP10JavaThreadS0_ (libjvm.so + 0xbbcce6)
                                               #19 0x00007b5904cda985 _ZN10JavaThread17thread_main_innerEv.part.0 (libjvm.so + 0xada985)
                                               #20 0x00007b59054693d7 _ZN6Thread8call_runEv (libjvm.so + 0x12693d7)
                                               #21 0x00007b590514c0a2 _ZL19thread_native_entryP6Thread (libjvm.so + 0xf4c0a2)
                                               #22 0x00007b5905c9f751 start_thread (libc.so.6 + 0x9f751)
                                               #23 0x00007b5905d2b814 __clone (libc.so.6 + 0x12b814)

                                               Stack trace of thread 852758:
                                               #0  0x00007b5905ca8472 __syscall_cancel_arch (libc.so.6 + 0xa8472)
                                               #1  0x00007b5905c9bf69 __GI___futex_abstimed_wait_cancelable64 (libc.so.6 + 0x9bf69)
                                               #2  0x00007b5905c9edf2 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x9edf2)
                                               #3  0x00007b5905158e43 _ZN6Parker4parkEbl (libjvm.so + 0xf58e43)
                                               #4  0x00007b59054b1ace Unsafe_Park (libjvm.so + 0x12b1ace)
                                               #5  0x00007b58eb943f85 n/a (n/a + 0x0)
                                               #6  0x00007b58eb93f438 n/a (n/a + 0x0)
                                               #7  0x00007b58eb93f438 n/a (n/a + 0x0)
                                               #8  0x00007b58eb93f5d2 n/a (n/a + 0x0)
                                               #9  0x00007b58eb93f5d2 n/a (n/a + 0x0)
                                               #10 0x00007b58eb93f5d2 n/a (n/a + 0x0)
                                               #11 0x00007b58eb93fad0 n/a (n/a + 0x0)
                                               #12 0x00007b58eb93f5d2 n/a (n/a + 0x0)
                                               #13 0x00007b58eb93f438 n/a (n/a + 0x0)
                                               #14 0x00007b58eb93f936 n/a (n/a + 0x0)
                                               #15 0x00007b58eb93f438 n/a (n/a + 0x0)
                                               #16 0x00007b58eb93f438 n/a (n/a + 0x0)
                                               #17 0x00007b58eb937fa6 n/a (n/a + 0x0)
                                               #18 0x00007b5904cc011b _ZN9JavaCalls11call_helperEP9JavaValueRK12methodHandleP17JavaCallArgumentsP10JavaThread (libjvm.so + 0xac011b)
                                               #19 0x00007b5904cc1cbb _ZN9JavaCalls12call_virtualEP9JavaValue6HandleP5KlassP6SymbolS6_P10JavaThread (libjvm.so + 0xac1cbb)
                                               #20 0x00007b5904dbcce6 _ZL12thread_entryP10JavaThreadS0_ (libjvm.so + 0xbbcce6)
                                               #21 0x00007b5904cda985 _ZN10JavaThread17thread_main_innerEv.part.0 (libjvm.so + 0xada985)
                                               #22 0x00007b59054693d7 _ZN6Thread8call_runEv (libjvm.so + 0x12693d7)
                                               #23 0x00007b590514c0a2 _ZL19thread_native_entryP6Thread (libjvm.so + 0xf4c0a2)
                                               #24 0x00007b5905c9f751 start_thread (libc.so.6 + 0x9f751)
                                               #25 0x00007b5905d2b814 __clone (libc.so.6 + 0x12b814)

...
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.64, NixOS, 27.05 (Axolotl), 27.05.20261209.a349d4b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - nixpkgs: `/nix/store/agx186f1zsr1bwdq57bf1mcz1x4nr7x7-source`

### Notify maintainers

Unfortunately, it seems that this module does not have maintainers. 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/601486
