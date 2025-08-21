From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git immediately dies on aarch64-darwin
Date: Thu, 21 Aug 2025 01:00:03 +0000
Message-ID: <208951.c3208584142@nixpkgs.nixlore.dev>
In-Reply-To: <208951@nixpkgs.nixlore.dev>
References: <208951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208951#issuecomment-3208584142
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm posting this so this can be found in search if someone searches the system log snippets. There's also been reports of a similar misbehaviour in https://github.com/NixOS/nixpkgs/issues/320900. I don't know what horrifying toolchain bug this is, but .. yeahhhh.

Matrix discussions:
- https://matrix.to/#/!KCM2lsE0d3vhMQY0:lix.systems/$gMc7qowy8dXKwXgUArYGeQTyzmu4q_uVhrqQ2lbyDKk?via=lix.systems&via=matrix.org&via=tchncs.de
- https://matrix.to/#/!lheuhImcToQZYTQTuI:nixos.org/$WTFn1SppYfp81TDHN7Zs0aTIDbBjK9r-qGdOsY68Q-Y?via=nixos.org&via=matrix.org&via=nixos.dev

Logs:
```
default	17:56:39.166069-0700	kernel	CODE SIGNING: cs_invalid_page(0x102bfc000): p=47053[git] final status 0x23020200, denying page sending SIGKILL
default	17:56:39.166080-0700	kernel	CODE SIGNING: process 47053[git]: rejecting invalid page at address 0x102bfc000 from offset 0x2cc000 in file "/nix/store/h4qkiw2ba16b3yi12kv3ricqg4h7mk8b-git-with-svn-2.50.1/bin/git" (cs_mtime:1.0 == mtime:1.0) (signed:1 validated:1 tainted:1 nx:0 wpmapped:0 dirty:0 depth:0)
default	17:56:39.166141-0700	kernel	git[47053] Corpse allowed 1 of 5
default	17:56:39.268970-0700	ReportCrash	Formulating fatal 309 report for corpse[47053] git
default	17:56:39.272169-0700	osanalyticshelper	creating type 309 as /Users/jade/Library/Logs/DiagnosticReports/.git-2025-08-20-175639.ips
default	17:56:39.276627-0700	osanalyticshelper	Saved type '309(<private>)' report (5 of max 25) at /Users/jade/Library/Logs/DiagnosticReports/git-2025-08-20-175639.ips
default	17:56:39.276736-0700	osanalyticshelper	xpc log creation type 309 result success: /Users/jade/Library/Logs/DiagnosticReports/git-2025-08-20-175639.ips
default	17:56:39.276823-0700	ReportCrash	client log create type 309 result success: /Users/jade/Library/Logs/DiagnosticReports/git-2025-08-20-175639.ips
default	17:56:39.276931-0700	ReportCrash	no MetricKit for process git type 309 bundleId (null)
default	17:56:39.279829-0700	ReportCrash	recordCrashEvent; isBeta 0, log: '/Users/jade/Library/Logs/DiagnosticReports/git-2025-08-20-175639.ips'
```
Crash report:
```
-------------------------------------
Translated Report (Full Report Below)
-------------------------------------

Process:               git [45478]
Path:                  /Volumes/VOLUME/*/git
Identifier:            git
Version:               ???
Code Type:             ARM-64 (Native)
Parent Process:        zsh [1580]
Responsible:           iTerm2 [1503]
User ID:               501

Date/Time:             2025-08-20 17:44:40.5231 -0700
OS Version:            macOS 15.6.1 (24G90)
Report Version:        12
Anonymous UUID:        7E0118D6-312C-2449-CC02-25F41EC86EC3


Time Awake Since Boot: 800 seconds

System Integrity Protection: enabled

Crashed Thread:        0  Dispatch queue: com.apple.main-thread

Exception Type:        EXC_BAD_ACCESS (SIGKILL (Code Signature Invalid))
Exception Codes:       UNKNOWN_0x32 at 0x00000001007a99fb
Exception Codes:       0x0000000000000032, 0x00000001007a99fb

Termination Reason:    Namespace CODESIGNING, Code 2 Invalid Page

VM Region Info: 0x1007a99fb is in 0x1004dc000-0x100818000;  bytes after start: 2939387  bytes before end: 452100
      REGION TYPE                    START - END         [ VSIZE] PRT/MAX SHRMOD  REGION DETAIL
      UNUSED SPACE AT START
--->  __TEXT                      1004dc000-100818000    [ 3312K] r-x/r-x SM=COW  /Volumes/VOLUME/*/git
      __DATA_CONST                100818000-100828000    [   64K] r--/rw- SM=COW  /Volumes/VOLUME/*/git

Thread 0 Crashed::  Dispatch queue: com.apple.main-thread
0   libintl.8.dylib               	       0x100970638 libintl_setlocale + 52
1   git                           	       0x1005ff8b0 init_git + 128
2   git                           	       0x1005ba9cc main + 28
3   dyld                          	       0x18c062b98 start + 6076


Thread 0 crashed with ARM Thread State (64-bit):
    x0: 0x0000000000000002   x1: 0x00000001007a99fb   x2: 0x000000016f922c20   x3: 0x0000000fffffc088
    x4: 0x0000000000000001   x5: 0x0000000000000010   x6: 0x0000000000000041   x7: 0x0000000000000000
    x8: 0x24cfc6a1a447006f   x9: 0x0000000000000402  x10: 0x0000000000000001  x11: 0x00000000000f4240
   x12: 0x000000000007f979  x13: 0x000000000008cd5a  x14: 0x0000000000000006  x15: 0x0000000000000000
   x16: 0x0000000100970604  x17: 0x00000001fb3ed5b8  x18: 0x0000000000000000  x19: 0x000000016f923328
   x20: 0x0000000000000001  x21: 0x000000016f922d48  x22: 0x0fffffff0009d71d  x23: 0x00000001fa118018
   x24: 0x00000001fa118150  x25: 0x000000016f922eb0  x26: 0x0000000000000000  x27: 0x0000000000000000
   x28: 0x0000000000000000   fp: 0x000000016f922c40   lr: 0x00000001005ff8b0
    sp: 0x000000016f922ac0   pc: 0x0000000100970638 cpsr: 0x00000000
   far: 0x00000001007a99fb  esr: 0x92000007 (Data Abort) byte read Translation fault

Binary Images:
       0x1004dc000 -        0x100817fff git (*) <8cdfda68-00c1-3027-9b02-9da672c9a90f> /Volumes/VOLUME/*/git
       0x100a14000 -        0x100ab3fff libpcre2-8.0.dylib (*) <b717fdd0-faf6-3127-80b0-3d0439f93996> /Volumes/VOLUME/*/libpcre2-8.0.dylib
       0x1008f0000 -        0x10090bfff libz-ng.2.2.4.dylib (*) <fc4b929e-79c0-344e-89b9-801cd3413a69> /Volumes/VOLUME/*/libz-ng.2.2.4.dylib
       0x100918000 -        0x100923fff libiconv.2.dylib (*) <4efca4f4-689c-3d4e-80e1-1c5ef2ec9fcb> /Volumes/VOLUME/*/libiconv.2.dylib
       0x100968000 -        0x100993fff libintl.8.dylib (*) <95cf7213-372f-3682-b606-9b19ff796b0d> /Volumes/VOLUME/*/libintl.8.dylib
       0x1008d8000 -        0x1008dbfff libcharset.1.dylib (*) <adf79308-bdf9-3854-b8e4-e4eb05539b14> /Volumes/VOLUME/*/libcharset.1.dylib
       0x18c05c000 -        0x18c0f7577 dyld (*) <3247e185-ced2-36ff-9e29-47a77c23e004> /usr/lib/dyld
               0x0 - 0xffffffffffffffff ??? (*) <00000000-0000-0000-0000-000000000000> ???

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
ReadOnly portion of Libraries: Total=850.1M resident=0K(0%) swapped_out_or_unallocated=850.1M(100%)
Writable regions: Total=529.5M written=224K(0%) resident=224K(0%) swapped_out=0K(0%) unallocated=529.3M(100%)

                                VIRTUAL   REGION 
REGION TYPE                        SIZE    COUNT (non-coalesced) 
===========                     =======  ======= 
Kernel Alloc Once                   32K        1 
MALLOC                           521.2M       11 
MALLOC guard page                   96K        6 
STACK GUARD                       56.0M        1 
Stack                             8176K        1 
__AUTH                             822K      161 
__AUTH_CONST                      12.8M      295 
__DATA                            3514K      280 
__DATA_CONST                      10.8M      301 
__DATA_DIRTY                       453K       88 
__FONT_DATA                        2352        1 
__LINKEDIT                       617.2M        7 
__OBJC_RO                         61.4M        1 
__OBJC_RW                         2396K        1 
__TEXT                           232.8M      310 
__TPRO_CONST                       128K        2 
page table in kernel               224K        1 
shared memory                       32K        1 
===========                     =======  ======= 
TOTAL                              1.5G     1469 
```
