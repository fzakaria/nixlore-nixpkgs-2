From: "kubukoz" <kubukoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `rustc.x86_64-darwin` presumably failing on M1 machines
Date: Wed, 21 Sep 2022 00:48:08 +0000
Message-ID: <162137.c1253061018@nixpkgs.nixlore.dev>
In-Reply-To: <162137@nixpkgs.nixlore.dev>
References: <162137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162137#issuecomment-1253061018
X-GitHub-Login: kubukoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ah, sure. I thought you didn't need that since it was in the report JSON above. I'm attaching the whole report:
```
-------------------------------------
Translated Report (Full Report Below)
-------------------------------------

Process:               rustc [22072]
Path:                  /private/tmp/*/rustc
Identifier:            rustc
Version:               ???
Code Type:             X86-64 (Translated)
Parent Process:        Exited process [22071]
Responsible:           nix [380]
User ID:               301

Date/Time:             2022-09-20 23:29:34.9984 +0200
OS Version:            macOS 12.5.1 (21G83)
Report Version:        12
Anonymous UUID:        EFC0D1C7-EC2A-3CC9-63CF-2AC12A27D6D2

Sleep/Wake UUID:       8259973E-78EF-4C7E-BED5-AFB507F6774C

Time Awake Since Boot: 15000 seconds
Time Since Wake:       2284 seconds

System Integrity Protection: enabled

Crashed Thread:        0  Dispatch queue: com.apple.main-thread

Exception Type:        EXC_BAD_INSTRUCTION (SIGILL)
Exception Codes:       0x0000000000000001, 0x0000000000000000
Exception Note:        EXC_CORPSE_NOTIFY

Termination Reason:    Namespace SIGNAL, Code 4 Illegal instruction: 4
Terminating Process:   exc handler [22072]

Thread 0 Crashed::  Dispatch queue: com.apple.main-thread
0   ???                           	       0x1022f30f8 _rjem_je_tsd_tcache_data_init + 520
1   ???                           	       0x1022f2ee7 _rjem_je_tsd_tcache_enabled_data_init + 39
2   ???                           	       0x1022f4ba5 _rjem_je_tsd_fetch_slow + 629
3   ???                           	       0x1022f513d _rjem_je_malloc_tsd_boot0 + 141
4   ???                           	       0x1022b77f8 jemalloc_constructor + 248
5   dyld                          	       0x2026a9e4f invocation function for block in dyld4::Loader::findAndRunAllInitializers(dyld4::RuntimeState&) const + 182
6   dyld                          	       0x2026d0911 invocation function for block in dyld3::MachOAnalyzer::forEachInitializer(Diagnostics&, dyld3::MachOAnalyzer::VMAddrConverter const&, void (unsigned int) block_pointer, void const*) const + 129
7   dyld                          	       0x2026c7e26 invocation function for block in dyld3::MachOFile::forEachSection(void (dyld3::MachOFile::SectionInfo const&, bool, bool&) block_pointer) const + 557
8   dyld                          	       0x202696db3 dyld3::MachOFile::forEachLoadCommand(Diagnostics&, void (load_command const*, bool&) block_pointer) const + 129
9   dyld                          	       0x2026c7bb7 dyld3::MachOFile::forEachSection(void (dyld3::MachOFile::SectionInfo const&, bool, bool&) block_pointer) const + 179
10  dyld                          	       0x2026d0342 dyld3::MachOAnalyzer::forEachInitializerPointerSection(Diagnostics&, void (unsigned int, unsigned int, unsigned char const*, bool&) block_pointer) const + 118
11  dyld                          	       0x2026d05b4 dyld3::MachOAnalyzer::forEachInitializer(Diagnostics&, dyld3::MachOAnalyzer::VMAddrConverter const&, void (unsigned int) block_pointer, void const*) const + 386
12  dyld                          	       0x2026a9d82 dyld4::Loader::findAndRunAllInitializers(dyld4::RuntimeState&) const + 144
13  dyld                          	       0x2026a9f0e dyld4::Loader::runInitializersBottomUp(dyld4::RuntimeState&, dyld3::Array<dyld4::Loader const*>&) const + 178
14  dyld                          	       0x2026a9fb2 dyld4::Loader::runInitializersBottomUpPlusUpwardLinks(dyld4::RuntimeState&) const + 108
15  dyld                          	       0x2026bd826 dyld4::APIs::runAllInitializersForMain() + 222
16  dyld                          	       0x20269b38d dyld4::prepare(dyld4::APIs&, dyld3::MachOAnalyzer const*) + 3443
17  dyld                          	       0x20269a4e4 start + 388

Thread 1:: com.apple.rosetta.exceptionserver
0   runtime                       	    0x7ff7ffead944 0x7ff7ffea9000 + 18756
1   runtime                       	    0x7ff7ffebb3e0 0x7ff7ffea9000 + 74720
2   runtime                       	    0x7ff7ffebce58 0x7ff7ffea9000 + 81496


Thread 0 crashed with X86 Thread State (64-bit):
  rax: 0x0000000000000027  rbx: 0x000000010aee2000  rcx: 0xb42e66536e53003f  rdx: 0x000000010aee2000
  rdi: 0x0000000000000009  rsi: 0x0000000000000003  rbp: 0x00000003089f3cf0  rsp: 0x00000003089f3b50
   r8: 0x0000000000000000   r9: 0x0000000000000027  r10: 0x0000000000000000  r11: 0x00000001023130b8
  r12: 0x00000003089f42f0  r13: 0x00000001022af558  r14: 0x0000000102312f08  r15: 0x00000001023130b8
  rip: <unavailable>       rfl: 0x0000000000000242
 tmp0: 0x00000001022f30f8 tmp1: 0x0000000000000215 tmp2: 0x00000001023b7094


Binary Images:
               0x0 - 0xffffffffffffffff ??? (*) <00000000-0000-0000-0000-000000000000> ???
       0x202695000 -        0x202700fff dyld (*) <f71fb3ca-5fcc-3577-9457-b047888a46d1> /usr/lib/dyld
    0x7ff7ffea9000 -     0x7ff7ffed8fff runtime (*) <ef33add1-6b70-3cc9-8bbc-c8544b609d2b> /usr/libexec/rosetta/runtime

External Modification Summary:
  Calls made by other processes targeting this process:
    task_for_pid: 0
    thread_create: 0
    thread_set_state: 0
  Calls made by this process:
    task_for_pid: 0
    thread_create: 0
    thread_set_state: 0
  Calls made by all processes on this machine:
    task_for_pid: 0
    thread_create: 0
    thread_set_state: 0

VM Region Summary:
ReadOnly portion of Libraries: Total=364.2M resident=0K(0%) swapped_out_or_unallocated=364.2M(100%)
Writable regions: Total=807.0M written=0K(0%) resident=0K(0%) swapped_out=0K(0%) unallocated=807.0M(100%)

                                   VIRTUAL   REGION 
REGION TYPE                           SIZE    COUNT (non-coalesced) 
===========                        =======  ======= 
CoreMedia Capture Data               2048K        1 
CoreMedia Capture Data (reserved)      32K        1         reserved VM address space (unallocated)
Kernel Alloc Once                       8K        1 
MALLOC                              145.1M       12 
MALLOC guard page                      96K        5 
MALLOC_MEDIUM (reserved)            120.0M        1         reserved VM address space (unallocated)
MALLOC_NANO (reserved)              384.0M        1         reserved VM address space (unallocated)
Rosetta Arena                        4096K        2 
Rosetta Generic                       692K      170 
Rosetta IndirectBranch                 32K        1 
Rosetta JIT                         128.0M        1 
Rosetta Return Stack                   20K        2 
Rosetta Thread Context                 20K        2 
Stack                                8176K        1 
Stack Guard                          56.0M        1 
VM_ALLOCATE                          10.4M       10 
VM_ALLOCATE (reserved)                 72K        9         reserved VM address space (unallocated)
__DATA                               14.1M       60 
__DATA_CONST                          288K       33 
__DATA_DIRTY                           58K       22 
__LINKEDIT                          231.4M       21 
__OBJC_RO                            82.8M        1 
__OBJC_RW                            3200K        2 
__TEXT                              132.8M       58 
dyld private memory                  1088K        3 
mapped file                           6.0G      196 
shared memory                          16K        1 
unshared pmap                        3088K        2 
===========                        =======  ======= 
TOTAL                                 7.3G      620 
TOTAL, minus reserved VM space        6.8G      620 
```
