From: "Congee" <Congee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xcodebuild segmentation fault on aarch64-darwin
Date: Mon, 18 Apr 2022 19:26:24 +0000
Message-ID: <169227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169227
X-GitHub-Login: Congee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`xcodebuild` crashes outright with a xcode project. Can anyone provide some pointers for debugging?

### Steps To Reproduce
Steps to reproduce the behavior:
1. `git clone https://github.com/exelban/stats`
2. `nix-shell -p xcodebuild`
3. `xcodebuild`

### Expected behavior
It should not ... crash

### Screenshots
https://user-images.githubusercontent.com/2083950/163863408-6ab76d94-3e80-4058-9629-9ded80dfbd6c.png

### Additional context
It fails for other projects. Stack trace is included. And, I don't have a native XCode.app installed, if this helps.

crash log
```
-------------------------------------
Translated Report (Full Report Below)
-------------------------------------

Process:               xcbuild [50470]
Path:                  /Volumes/VOLUME/*/xcbuild
Identifier:            xcbuild
Version:               ???
Code Type:             ARM-64 (Native)
Parent Process:        zsh [50068]
User ID:               501

Date/Time:             2022-04-18 15:06:13.0430 -0400
OS Version:            macOS 12.3.1 (21E258)
Report Version:        12
Anonymous UUID:        7BB02881-AEEA-5C75-7E0C-9FF7C4F633DC

Sleep/Wake UUID:       7FDC912A-6EB1-4331-836C-56098A7B579D

Time Awake Since Boot: 330000 seconds
Time Since Wake:       49482 seconds

System Integrity Protection: enabled

Crashed Thread:        0  Dispatch queue: com.apple.main-thread

Exception Type:        EXC_BAD_ACCESS (SIGSEGV)
Exception Codes:       KERN_INVALID_ADDRESS at 0x0000000000000038
Exception Codes:       0x0000000000000001, 0x0000000000000038
Exception Note:        EXC_CORPSE_NOTIFY

Termination Reason:    Namespace SIGNAL, Code 11 Segmentation fault: 11
Terminating Process:   exc handler [50470]

VM Region Info: 0x38 is not in any region.  Bytes before following region: 4296294344
      REGION TYPE                    START - END         [ VSIZE] PRT/MAX SHRMOD  REGION DETAIL
      UNUSED SPACE AT START
--->  
      __TEXT                      100144000-100150000    [   48K] r-x/r-x SM=COW  ...UME/*/xcbuild

Thread 0 Crashed::  Dispatch queue: com.apple.main-thread
0   ???                           	       0x1004dba3c AddDependencies(DependenciesContext const&, std::__1::shared_ptr<pbxproj::PBX::Target> const&) + 192
1   ???                           	       0x1004dbfd0 pbxbuild::Build::DependencyResolver::resolveLegacyDependencies(pbxbuild::Build::Context const&, bool, ext::optional<std::__1::vector<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char> >, std::__1::allocator<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char> > > > > const&) const + 240
2   ???                           	       0x1004dbfd0 pbxbuild::Build::DependencyResolver::resolveLegacyDependencies(pbxbuild::Build::Context const&, bool, ext::optional<std::__1::vector<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char> >, std::__1::allocator<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char> > > > > const&) const + 240
3   ???                           	       0x1003c7c74 xcexecution::Parameters::resolveDependencies(pbxbuild::Build::Environment const&, pbxbuild::Build::Context const&) const + 124
4   ???                           	       0x1003caa74 xcexecution::SimpleExecutor::build(process::User const*, process::Context const*, process::Launcher*, libutil::Filesystem*, pbxbuild::Build::Environment const&, xcexecution::Parameters const&) + 236
5   ???                           	       0x10036d048 xcdriver::BuildAction::Run(process::User const*, process::Context const*, process::Launcher*, libutil::Filesystem*, xcdriver::Options const&) + 1428
6   ???                           	       0x10036a720 xcdriver::Driver::Run(process::User const*, process::Context const*, process::Launcher*, libutil::Filesystem*) + 276
7   ???                           	       0x10014fe94 main + 92
8   dyld                          	       0x100285088 start + 516


Thread 0 crashed with ARM Thread State (64-bit):
    x0: 0x000000016fcb77c8   x1: 0x000060000178a240   x2: 0x0000000000000000   x3: 0x00000001c2448ff8
    x4: 0x0000000000001200   x5: 0x0000000000000020   x6: 0x0000000000000000   x7: 0x000000016fcb8248
    x8: 0x00006000030ad458   x9: 0x0000000000000000  x10: 0x000060000178a580  x11: 0x00000000000007fd
   x12: 0x0000000000000035  x13: 0x00000000dc7f003a  x14: 0x00000000dc9f0800  x15: 0x00000000000003e1
   x16: 0x0000000080000000  x17: 0x000000005c800000  x18: 0x0000000000000000  x19: 0x000060000178a240
   x20: 0x000000016fcb77c8  x21: 0x000060000178ff40  x22: 0x000000016fcb8768  x23: 0x000000016fcb7918
   x24: 0x0000600002cadc90  x25: 0x0000000000000000  x26: 0xffffffffffffffff  x27: 0x0000000000000001
   x28: 0x000060000178ff00   fp: 0x000000016fcb77a0   lr: 0x00000001004dbfd0
    sp: 0x000000016fcb76e0   pc: 0x00000001004dba3c cpsr: 0x80001000
   far: 0x0000000000000038  esr: 0x92000006 (Data Abort) byte read Translation fault

Binary Images:
               0x0 - 0xffffffffffffffff ??? (*) <00000000-0000-0000-0000-000000000000> ???
       0x100280000 -        0x1002dffff dyld (*) <fbb89662-e6f2-3434-b542-f75185ac5e74> /usr/lib/dyld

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
ReadOnly portion of Libraries: Total=667.2M resident=0K(0%) swapped_out_or_unallocated=667.2M(100%)
Writable regions: Total=804.4M written=0K(0%) resident=0K(0%) swapped_out=0K(0%) unallocated=804.4M(100%)

                                VIRTUAL   REGION 
REGION TYPE                        SIZE    COUNT (non-coalesced) 
===========                     =======  ======= 
Activity Tracing                   256K        1 
Kernel Alloc Once                   32K        1 
MALLOC                           172.2M       18 
MALLOC guard page                   96K        5 
MALLOC_MEDIUM (reserved)         240.0M        2         reserved VM address space (unallocated)
MALLOC_NANO (reserved)           384.0M        1         reserved VM address space (unallocated)
STACK GUARD                       56.0M        1 
Stack                             8176K        1 
__AUTH                             220K       44 
__AUTH_CONST                      2887K      122 
__DATA                            1291K      140 
__DATA_CONST                      4016K      147 
__DATA_DIRTY                       233K       50 
__LINKEDIT                       585.4M       27 
__OBJC_CONST                       260K       29 
__OBJC_RO                         82.9M        1 
__OBJC_RW                         3152K        1 
__TEXT                            81.8M      154 
__UNICODE                          592K        1 
dyld private memory               1024K        1 
shared memory                       32K        2 
===========                     =======  ======= 
TOTAL                              1.6G      749 
TOTAL, minus reserved VM space  1000.0M      749 



-----------
Full Report
-----------

{"app_name":"xcbuild","timestamp":"2022-04-18 15:06:13.00 -0400","app_version":"","slice_uuid":"00000000-0000-0000-0000-000000000000","build_version":"","platform":1,"share_with_app_devs":1,"is_first_party":1,"bug_type":"309","os_version":"macOS 12.3.1 (21E258)","incident_id":"7A010F52-09D5-4E25-8479-979ACDE0914E","name":"xcbuild"}
{
  "uptime" : 330000,
  "procLaunch" : "2022-04-18 15:06:12.9970 -0400",
  "procRole" : "Unspecified",
  "version" : 2,
  "userID" : 501,
  "deployVersion" : 210,
  "modelCode" : "MacBookPro18,4",
  "procStartAbsTime" : 7938146094408,
  "coalitionID" : 576,
  "osVersion" : {
    "train" : "macOS 12.3.1",
    "build" : "21E258",
    "releaseType" : "User"
  },
  "captureTime" : "2022-04-18 15:06:13.0430 -0400",
  "incident" : "7A010F52-09D5-4E25-8479-979ACDE0914E",
  "bug_type" : "309",
  "pid" : 50470,
  "procExitAbsTime" : 7938147186585,
  "translated" : false,
  "cpuType" : "ARM-64",
  "procName" : "xcbuild",
  "procPath" : "\/Volumes\/VOLUME\/*\/xcbuild",
  "parentProc" : "zsh",
  "parentPid" : 50068,
  "coalitionName" : "net.kovidgoyal.kitty",
  "crashReporterKey" : "7BB02881-AEEA-5C75-7E0C-9FF7C4F633DC",
  "responsiblePid" : 1392,
  "wakeTime" : 49482,
  "sleepWakeUUID" : "7FDC912A-6EB1-4331-836C-56098A7B579D",
  "sip" : "enabled",
  "vmRegionInfo" : "0x38 is not in any region.  Bytes before following region: 4296294344\n      REGION TYPE                    START - END         [ VSIZE] PRT\/MAX SHRMOD  REGION DETAIL\n      UNUSED SPACE AT START\n--->  \n      __TEXT                      100144000-100150000    [   48K] r-x\/r-x SM=COW  ...UME\/*\/xcbuild",
  "isCorpse" : 1,
  "exception" : {"codes":"0x0000000000000001, 0x0000000000000038","rawCodes":[1,56],"type":"EXC_BAD_ACCESS","signal":"SIGSEGV","subtype":"KERN_INVALID_ADDRESS at 0x0000000000000038"},
  "termination" : {"flags":0,"code":11,"namespace":"SIGNAL","indicator":"Segmentation fault: 11","byProc":"exc handler","byPid":50470},
  "vmregioninfo" : "0x38 is not in any region.  Bytes before following region: 4296294344\n      REGION TYPE                    START - END         [ VSIZE] PRT\/MAX SHRMOD  REGION DETAIL\n      UNUSED SPACE AT START\n--->  \n      __TEXT                      100144000-100150000    [   48K] r-x\/r-x SM=COW  ...UME\/*\/xcbuild",
  "extMods" : {"caller":{"thread_create":0,"thread_set_state":0,"task_for_pid":0},"system":{"thread_create":0,"thread_set_state":0,"task_for_pid":0},"targeted":{"thread_create":0,"thread_set_state":0,"task_for_pid":0},"warnings":0},
  "faultingThread" : 0,
  "threads" : [{"triggered":true,"id":4349594,"threadState":{"x":[{"value":6170572744},{"value":105553140949568},{"value":0},{"value":7554240504,"symbolLocation":0,"symbol":"nanov2_free_definite_size"},{"value":4608},{"value":32},{"value":0},{"value":6170575432},{"value":105553167307864},{"value":0},{"value":105553140950400},{"value":2045},{"value":53},{"value":3699310650},{"value":3701409792},{"value":993},{"value":2147483648},{"value":1551892480},{"value":0},{"value":105553140949568},{"value":6170572744},{"value":105553140973376},{"value":6170576744},{"value":6170573080},{"value":105553163115664},{"value":0},{"value":18446744073709551615},{"value":1},{"value":105553140973312}],"flavor":"ARM_THREAD_STATE64","lr":{"value":4300062672},"cpsr":{"value":2147487744},"fp":{"value":6170572704},"sp":{"value":6170572512},"esr":{"value":2449473542,"description":"(Data Abort) byte read Translation fault"},"pc":{"value":4300061244,"matchesCrashFrame":1},"far":{"value":56}},"queue":"com.apple.main-thread","frames":[{"imageOffset":4300061244,"symbol":"AddDependencies(DependenciesContext const&, std::__1::shared_ptr<pbxproj::PBX::Target> const&)","symbolLocation":192,"imageIndex":0},{"imageOffset":4300062672,"symbol":"pbxbuild::Build::DependencyResolver::resolveLegacyDependencies(pbxbuild::Build::Context const&, bool, ext::optional<std::__1::vector<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char> >, std::__1::allocator<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char> > > > > const&) const","symbolLocation":240,"imageIndex":0},{"imageOffset":4300062672,"symbol":"pbxbuild::Build::DependencyResolver::resolveLegacyDependencies(pbxbuild::Build::Context const&, bool, ext::optional<std::__1::vector<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char> >, std::__1::allocator<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char> > > > > const&) const","symbolLocation":240,"imageIndex":0},{"imageOffset":4298931316,"symbol":"xcexecution::Parameters::resolveDependencies(pbxbuild::Build::Environment const&, pbxbuild::Build::Context const&) const","symbolLocation":124,"imageIndex":0},{"imageOffset":4298943092,"symbol":"xcexecution::SimpleExecutor::build(process::User const*, process::Context const*, process::Launcher*, libutil::Filesystem*, pbxbuild::Build::Environment const&, xcexecution::Parameters const&)","symbolLocation":236,"imageIndex":0},{"imageOffset":4298559560,"symbol":"xcdriver::BuildAction::Run(process::User const*, process::Context const*, process::Launcher*, libutil::Filesystem*, xcdriver::Options const&)","symbolLocation":1428,"imageIndex":0},{"imageOffset":4298549024,"symbol":"xcdriver::Driver::Run(process::User const*, process::Context const*, process::Launcher*, libutil::Filesystem*)","symbolLocation":276,"imageIndex":0},{"imageOffset":4296343188,"symbol":"main","symbolLocation":92,"imageIndex":0},{"imageOffset":20616,"symbol":"start","symbolLocation":516,"imageIndex":1}]}],
  "usedImages" : [
  {
    "size" : 0,
    "source" : "A",
    "base" : 0,
    "uuid" : "00000000-0000-0000-0000-000000000000"
  },
  {
    "source" : "P",
    "arch" : "arm64e",
    "base" : 4297588736,
    "size" : 393216,
    "uuid" : "fbb89662-e6f2-3434-b542-f75185ac5e74",
    "path" : "\/usr\/lib\/dyld",
    "name" : "dyld"
  }
],
  "sharedCache" : {
  "base" : 7552958464,
  "size" : 3136438272,
  "uuid" : "1df3dfc1-141a-35d0-a4e5-f1e113894c6e"
},
  "vmSummary" : "ReadOnly portion of Libraries: Total=667.2M resident=0K(0%) swapped_out_or_unallocated=667.2M(100%)\nWritable regions: Total=804.4M written=0K(0%) resident=0K(0%) swapped_out=0K(0%) unallocated=804.4M(100%)\n\n                                VIRTUAL   REGION \nREGION TYPE                        SIZE    COUNT (non-coalesced) \n===========                     =======  ======= \nActivity Tracing                   256K        1 \nKernel Alloc Once                   32K        1 \nMALLOC                           172.2M       18 \nMALLOC guard page                   96K        5 \nMALLOC_MEDIUM (reserved)         240.0M        2         reserved VM address space (unallocated)\nMALLOC_NANO (reserved)           384.0M        1         reserved VM address space (unallocated)\nSTACK GUARD                       56.0M        1 \nStack                             8176K        1 \n__AUTH                             220K       44 \n__AUTH_CONST                      2887K      122 \n__DATA                            1291K      140 \n__DATA_CONST                      4016K      147 \n__DATA_DIRTY                       233K       50 \n__LINKEDIT                       585.4M       27 \n__OBJC_CONST                       260K       29 \n__OBJC_RO                         82.9M        1 \n__OBJC_RW                         3152K        1 \n__TEXT                            81.8M      154 \n__UNICODE                          592K        1 \ndyld private memory               1024K        1 \nshared memory                       32K        2 \n===========                     =======  ======= \nTOTAL                              1.6G      749 \nTOTAL, minus reserved VM space  1000.0M      749 \n",
  "legacyInfo" : {
  "threadTriggered" : {
    "queue" : "com.apple.main-thread"
  }
},
  "trialInfo" : {
  "rollouts" : [
    {
      "rolloutId" : "60356660bbe37970735c5624",
      "factorPackIds" : {

      },
      "deploymentId" : 240000027
    },
    {
      "rolloutId" : "5fc94383418129005b4e9ae0",
      "factorPackIds" : {

      },
      "deploymentId" : 240000334
    }
  ],
  "experiments" : [

  ]
}
}
```
### Notify maintainers

@copumpkin
@matthewbauer

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 21.4.0, macOS 12.3.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.6.1`
 - channels(cwu): `""`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/169227
