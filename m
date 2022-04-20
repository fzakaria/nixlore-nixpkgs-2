From: "Quentin-M" <Quentin-M@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] google-chrome: add support for Apple M1
Date: Wed, 20 Apr 2022 05:29:23 +0000
Message-ID: <162467.c1103486438@nixpkgs.nixlore.dev>
In-Reply-To: <162467@nixpkgs.nixlore.dev>
References: <162467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162467#issuecomment-1103486438
X-GitHub-Login: Quentin-M
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@steinybot I'm really excited to see Chrom(e/ium) back on nixpkgs-darwin. I'd like to test it for x86_64-darwin, what particular steps (if any) do you take in postBuild? The signature of the binary output is wrong, self-signed it, but still getting pretty gnarly crashes.

```
 ./result/bin/Applications/Google\ Chrome.app/Contents/MacOS/Google\ Chrome
[0420/131622.259289:ERROR:file_io.cc(94)] ReadExactly: expected 8, observed 0
2022-04-20 13:16:22.565 Google Chrome[54605:5174148] KSRegistrationInstallAction: exception when launching a task: Couldn't posix_spawn: error 85
[54605:259:0420/131622.757646:ERROR:keychain_password_mac.mm(103)] Keychain lookup failed: Error Domain=NSOSStatusErrorDomain Code=-25293 "errKCAuthFailed / errSecAuthFailed:  / Authorization/Authentication failed." (-25293)
[54605:54531:0420/131622.792602:ERROR:token_service_table.cc(139)] Failed to decrypt token for service AccountId-100259897730965446446
[54605:259:0420/131628.275678:ERROR:gpu_process_host.cc(968)] GPU process launch failed: error_code=1003
[54605:259:0420/131628.277406:ERROR:network_service_instance_impl.cc(978)] Network service crashed, restarting service.
[54605:259:0420/131628.329084:ERROR:gpu_process_host.cc(968)] GPU process launch failed: error_code=1003
[54605:259:0420/131628.331130:ERROR:network_service_instance_impl.cc(978)] Network service crashed, restarting service.
[54605:35331:0420/131638.497260:ERROR:gcm_store_impl.cc(955)] Failed to restore security token.
[54605:259:0420/131638.566097:ERROR:gpu_process_host.cc(968)] GPU process launch failed: error_code=1003
[54605:259:0420/131638.593312:ERROR:network_service_instance_impl.cc(978)] Network service crashed, restarting service.
[54605:259:0420/131638.640307:ERROR:gpu_process_host.cc(968)] GPU process launch failed: error_code=1003
[54605:259:0420/131638.642251:ERROR:network_service_instance_impl.cc(978)] Network service crashed, restarting service.
[54605:259:0420/131638.667486:ERROR:gpu_process_host.cc(968)] GPU process launch failed: error_code=1003
[54605:259:0420/131638.682781:ERROR:network_service_instance_impl.cc(978)] Network service crashed, restarting service.
[54605:259:0420/131638.697866:ERROR:gpu_process_host.cc(968)] GPU process launch failed: error_code=1003
[54605:259:0420/131638.697930:FATAL:gpu_data_manager_impl_private.cc(447)] GPU process isn't usable. Goodbye.
[1]    54605 trace trap  ./result/bin/Applications/Google\ Chrome.app/Contents/MacOS/Google\ Chrome
```

```
-------------------------------------
Translated Report (Full Report Below)
-------------------------------------

Process:               Google Chrome [54841]
Path:                  /Users/USER/*/Google Chrome.app/Contents/MacOS/Google Chrome
Identifier:            com.google.Chrome
Version:               100.0.4896.127 (4896.127)
Code Type:             X86-64 (Native)
Parent Process:        launchd [1]
User ID:               503

Date/Time:             2022-04-20 13:19:13.6289 +0800
OS Version:            macOS 12.3.1 (21E258)
Report Version:        12
Bridge OS Version:     6.4 (19P4243)
Anonymous UUID:        436EB794-E574-FD4C-F69C-A132A06D7D99

Sleep/Wake UUID:       63FD6A03-7329-4D64-B4B8-9125D56DB1CA

Time Awake Since Boot: 190000 seconds
Time Since Wake:       1867 seconds

System Integrity Protection: enabled

Crashed Thread:        0  CrBrowserMain  Dispatch queue: com.apple.main-thread

Exception Type:        EXC_BREAKPOINT (SIGTRAP)
Exception Codes:       0x0000000000000002, 0x0000000000000000
Exception Note:        EXC_CORPSE_NOTIFY

Termination Reason:    Namespace SIGNAL, Code 5 Trace/BPT trap: 5
Terminating Process:   exc handler [54841]

Thread 0 Crashed:: CrBrowserMain Dispatch queue: com.apple.main-thread
0   Google Chrome Framework       	       0x10825192f ChromeMain + 59298847
1   Google Chrome Framework       	       0x10605710a ChromeMain + 23669754
2   Google Chrome Framework       	       0x1060540fe ChromeMain + 23657454
3   Google Chrome Framework       	       0x106053013 ChromeMain + 23653123
4   Google Chrome Framework       	       0x10605d5a6 ChromeMain + 23695510
5   Google Chrome Framework       	       0x10605e1b7 ChromeMain + 23698599
6   Google Chrome Framework       	       0x105f08211 ChromeMain + 22297857
7   Google Chrome Framework       	       0x105f57cae ChromeMain + 22624158
8   Google Chrome Framework       	       0x105f57ea4 ChromeMain + 22624660
9   Google Chrome Framework       	       0x10829aae4 ChromeMain + 59598292
10  Google Chrome Framework       	       0x1082bca68 ChromeMain + 59737432
11  Google Chrome Framework       	       0x108303ddc ChromeMain + 60029132
12  Google Chrome Framework       	       0x104b4d10a ChromeMain + 1608698
13  Google Chrome Framework       	       0x10830352f ChromeMain + 60026911
14  CoreFoundation                	    0x7ff81497eaeb __CFRUNLOOP_IS_CALLING_OUT_TO_A_SOURCE0_PERFORM_FUNCTION__ + 17
15  CoreFoundation                	    0x7ff81497ea53 __CFRunLoopDoSource0 + 180
16  CoreFoundation                	    0x7ff81497e7cd __CFRunLoopDoSources0 + 242
17  CoreFoundation                	    0x7ff81497d1e8 __CFRunLoopRun + 892
18  CoreFoundation                	    0x7ff81497c7ac CFRunLoopRunSpecific + 562
19  HIToolbox                     	    0x7ff81d603ce6 RunCurrentEventLoopInMode + 292
20  HIToolbox                     	    0x7ff81d603a4a ReceiveNextEventCommon + 594
21  HIToolbox                     	    0x7ff81d6037e5 _BlockUntilNextEventMatchingListInModeWithFilter + 70
22  AppKit                        	    0x7ff8173a353d _DPSNextEvent + 927
23  AppKit                        	    0x7ff8173a1bfa -[NSApplication(NSEvent) _nextEventMatchingEventMask:untilDate:inMode:dequeue:] + 1394
24  Google Chrome Framework       	       0x107e9e19f ChromeMain + 55417999
25  Google Chrome Framework       	       0x104b4d10a ChromeMain + 1608698
26  Google Chrome Framework       	       0x107e9e0e1 ChromeMain + 55417809
27  AppKit                        	    0x7ff8173942a9 -[NSApplication run] + 586
28  Google Chrome Framework       	       0x108304746 ChromeMain + 60031542
29  Google Chrome Framework       	       0x108302feb ChromeMain + 60025563
30  Google Chrome Framework       	       0x1082bdbba ChromeMain + 59741866
31  Google Chrome Framework       	       0x108280e18 ChromeMain + 59492616
32  Google Chrome Framework       	       0x105f1cf54 ChromeMain + 22383172
33  Google Chrome Framework       	       0x105f1a3ed ChromeMain + 22372061
34  Google Chrome Framework       	       0x107e42233 ChromeMain + 55041315
35  Google Chrome Framework       	       0x107e40a89 ChromeMain + 55035257
36  Google Chrome Framework       	       0x1049c4620 ChromeMain + 272
37  Google Chrome                 	       0x10484385b main + 203
38  dyld                          	       0x10ee0451e start + 462
```
