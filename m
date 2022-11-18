From: "lstrojny" <lstrojny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: 1Password does not start on macOS Ventura
Date: Fri, 18 Nov 2022 11:39:03 +0000
Message-ID: <201757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201757
X-GitHub-Login: lstrojny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`_1password-gui` does not start on the Mac.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install `_1password-beta`
2. Open via symlink, sandbox violation
3. Copying the app into the Application folder, sandbox violation

### Expected behavior
1Password should start

### Additional context
```
Sandbox: 1Password Helper (GPU)(27779) deny(1) mach-lookup com.apple.analyticsd
Violation:       deny(1) mach-lookup com.apple.analyticsd
Process:         1Password Helper (GPU) [27779]
Path:            /nix/store/bfqym81pgapdzb9i0r6pxlakvsnqrq8n-1password-8.9.10-1.BETA/Applications/1Password.app/Contents/Frameworks/1Password Helper (GPU).app/Contents/MacOS/1Password Helper (GPU)
Load Address:    0x102cd0000
Identifier:      com.1password.1password.helper.GPU
Version:         8.9.10-1.BETA.133107 (???)
Code Type:       arm64 (Native)
Parent Process:  1Password Helper (GPU) [27776]
Responsible:     /nix/store/bfqym81pgapdzb9i0r6pxlakvsnqrq8n-1password-8.9.10-1.BETA/Applications/1Password.app/Contents/MacOS/1Password
User ID:         501

Date/Time:       2022-11-18 12:33:11.142 GMT+1
OS Version:      macOS 13.0.1 (22A400)
Release Type:    User
Report Version:  8

MetaData: {"target":"com.apple.analyticsd","flags":3221225477,"hardware":"J316s","build":"macOS 13.0.1 (22A400)","process_path":["nix","store","bfqym81pgapdzb9i0r6pxlakvsnqrq8n-1password-8.9.10-1.BETA","Applications","1Password.app","Contents","Frameworks","1Password Helper (GPU).app","Contents","MacOS","1Password Helper (GPU)"],"platform_binary":"no","team-id":"2BUA8C4S2C","policy-description":"Sandbox","pid":27779,"mach_namespace":1,"checker-pid":1,"responsible-process-team-id":"2BUA8C4S2C","process-path":"\/nix\/store\/bfqym81pgapdzb9i0r6pxlakvsnqrq8n-1password-8.9.10-1.BETA\/Applications\/1Password.app\/Contents\/Frameworks\/1Password Helper (GPU).app\/Contents\/MacOS\/1Password Helper (GPU)","responsible-process-path":"\/nix\/store\/bfqym81pgapdzb9i0r6pxlakvsnqrq8n-1password-8.9.10-1.BETA\/Applications\/1Password.app\/Contents\/MacOS\/1Password","apple-internal":false,"sandbox_checker":"launchd","signing-id":"com.1password.1password.helper.GPU","summary":"deny(1) mach-lookup com.apple.analyticsd","binary-in-trust-cache":false,"uid":501,"operation":"mach-lookup","errno":1,"normalized_target":["com.apple.analyticsd"],"profile-in-collection":false,"responsible-process-signing-id":"com.1password.1password","platform-binary":false,"checker":"launchd","global-name":"com.apple.analyticsd","platform-policy":false,"profile-flags":2,"primary-filter":"global-name","primary-filter-value":"com.apple.analyticsd","action":"deny","process":"1Password Helper (GPU)","release-type":"User"}

Thread 0 (id: 315773, CrGpuMain):
0   libsystem_kernel.dylib        	0x000000018c43adf0 mach_msg2_trap + 8
1   libsystem_kernel.dylib        	0x000000018c443638 mach_msg_overwrite + 540
2   libsystem_kernel.dylib        	0x000000018c43b16c mach_msg + 24
3   libxpc.dylib                  	0x000000018c206c80 _xpc_pipe_mach_msg + 56
4   libxpc.dylib                  	0x000000018c2064fc _xpc_pipe_routine + 356
5   libxpc.dylib                  	0x000000018c1dfe40 _xpc_interface_routine + 208
6   libxpc.dylib                  	0x000000018c1e587c _xpc_look_up_endpoint + 268
7   libxpc.dylib                  	0x000000018c1e5704 _xpc_connection_bootstrap_look_up_slow + 396
8   libxpc.dylib                  	0x000000018c1e5034 _xpc_connection_init + 1004
9   libxpc.dylib                  	0x000000018c1e4bd4 _xpc_connection_activate_if_needed + 296
10  CoreAnalytics                 	0x00000001936e0c88 CoreAnalytics::Client::initConnection() + 276
11  CoreAnalytics                 	0x00000001936c4074 CoreAnalytics::Client::init() + 68
12  libdispatch.dylib             	0x000000018c2f3504 _dispatch_client_callout + 20
13  libdispatch.dylib             	0x000000018c302a9c _dispatch_lane_barrier_sync_invoke_and_complete + 56
14  CoreAnalytics                 	0x00000001936df9c8 invocation function for block in CoreAnalytics::Client::get() + 124
15  libdispatch.dylib             	0x000000018c2f3504 _dispatch_client_callout + 20
16  libdispatch.dylib             	0x000000018c2f4d50 _dispatch_once_callout + 32
17  CoreAnalytics                 	0x00000001936c3e14 CoreAnalytics::Client::get() + 80
18  CoreAnalytics                 	0x00000001936c9074 AnalyticsSendEventInternal(NSString const*, NSDictionary<NSString*, NSObject*>* () block_pointer, XPCMessagePriority, EventPayloadFormat) + 104
19  CoreAnalytics                 	0x00000001936c5818 AnalyticsSendEventLazy + 24
20  Security                      	0x000000018ecf07d0 +[SecCoreAnalytics sendEventLazy:builder:] + 288
21  Security                      	0x000000018ee6f120 __countLegacyAPI_block_invoke + 188
22  libdispatch.dylib             	0x000000018c2f3504 _dispatch_client_callout + 20
23  libdispatch.dylib             	0x000000018c2f4d50 _dispatch_once_callout + 32
24  Security                      	0x000000018ee6f060 countLegacyAPI + 292
25  Security                      	0x000000018eeedc34 SecTrustSetKeychains + 44
26  Security                      	0x000000018ee00790 CERT_VerifyCert + 264
27  Security                      	0x000000018ee08678 SecCmsSignedDataVerifySignerInfo_internal + 972
28  Security                      	0x000000018ee08ecc CMSDecoderCopySignerStatus + 192
29  Security                      	0x000000018ee20eac Security::CodeSigning::SecStaticCode::validateDirectory() + 964
30  Security                      	0x000000018ee24ce8 Security::CodeSigning::SecStaticCode::validateNonResourceComponents() + 24
31  Security                      	0x000000018ee295a8 Security::CodeSigning::SecStaticCode::staticValidateCore(unsigned int, Security::CodeSigning::SecRequirement const*) + 72
32  Security                      	0x000000018ee28650 Security::CodeSigning::SecStaticCode::staticValidate(unsigned int, Security::CodeSigning::SecRequirement const*) + 308
33  Security                      	0x000000018ee1d70c SecStaticCodeCheckValidityWithErrors + 228
34  CoreMedia                     	0x000000019591a08c figRegistryAddResultItem + 192
35  CoreFoundation                	0x000000018c5231d4 __CFSetApplyFunction_block_invoke + 28
36  CoreFoundation                	0x000000018c522fec CFBasicHashApply + 148
37  CoreFoundation                	0x000000018c522f30 CFSetApplyFunction + 320
38  CoreMedia                     	0x0000000195919f18 FigRegistryCopyFilteredItemList + 272
39  VideoToolbox                  	0x000000019937989c
40  VideoToolbox                  	0x00000001991a0edc VTDecompressionSessionCreateWithOptions + 2308
41  Electron Framework            	0x000000010ba0d2d8 v8::internal::compiler::Schedule::GetBlockById(v8::internal::compiler::BasicBlock::Id) + 942316
42  Electron Framework            	0x000000010ba0b684 v8::internal::compiler::Schedule::GetBlockById(v8::internal::compiler::BasicBlock::Id) + 935064
43  Electron Framework            	0x000000010fd518f8 node::CommonEnvironmentSetup::event_loop() const + 7101112
44  Electron Framework            	0x000000010e8c3a58 v8::internal::SetupIsolateDelegate::SetupHeap(v8::internal::Heap*) + 36729876
45  Electron Framework            	0x000000010fd5150c node::CommonEnvironmentSetup::event_loop() const + 7100108
46  Electron Framework            	0x000000010af3d2e4 v8::internal::compiler::BasicBlock::set_loop_header(v8::internal::compiler::BasicBlock*) + 14208
47  Electron Framework            	0x000000010af3dca0 v8::internal::compiler::BasicBlock::set_loop_header(v8::internal::compiler::BasicBlock*) + 16700
48  Electron Framework            	0x000000010af3c7b8 v8::internal::compiler::BasicBlock::set_loop_header(v8::internal::compiler::BasicBlock*) + 11348
49  Electron Framework            	0x000000010af3cc70 v8::internal::compiler::BasicBlock::set_loop_header(v8::internal::compiler::BasicBlock*) + 12556
50  Electron Framework            	0x000000010acb5b30 ElectronMain + 128
51  1Password Helper (GPU)        	0x0000000102cd09a0
52  dyld                          	0x000000018c14fe50 start + 2544

Thread 1 (id: 315778):
0   libsystem_kernel.dylib        	0x000000018c43ca9c __workq_kernreturn + 8
1   libsystem_pthread.dylib       	0x000000018c474e20 start_wqthread + 8

Thread 2 (id: 315779):
0   libsystem_kernel.dylib        	0x000000018c43ca9c __workq_kernreturn + 8
1   libsystem_pthread.dylib       	0x000000018c474e20 start_wqthread + 8

Binary Images:
       0x102cd0000 -        0x102cd08bf  com.1password.1password.helper.GPU (8.9.10-1.BETA.133107) <4c4c44a6-5555-3144-a192-8b58f8e8c887> /nix/store/bfqym81pgapdzb9i0r6pxlakvsnqrq8n-1password-8.9.10-1.BETA/Applications/1Password.app/Contents/Frameworks/1Password Helper (GPU).app/Contents/MacOS/1Password Helper (GPU)
       0x10aab8000 -        0x10aabbfff  com.github.Electron.framework (21.0.1) <4c4c44f8-5555-3144-a1c4-fc260f9f05b6> /nix/store/bfqym81pgapdzb9i0r6pxlakvsnqrq8n-1password-8.9.10-1.BETA/Applications/1Password.app/Contents/Frameworks/Electron Framework.framework/Versions/A/Electron Framework
       0x18c14a000 -        0x18c14afff  com.apple.darwin.ignition (1.0.0 - 46.41.2) <de46dd52-4994-3fd8-b4b4-e352a1a19354> /usr/lib/dyld
       0x18c1da000 -        0x18c1db29b  libxpc.dylib <44992a1e-d222-3d40-841d-e2cf9e26f67e> /usr/lib/system/libxpc.dylib
       0x18c2ef000 -        0x18c2f0fd3  libdispatch.dylib <40c9c98c-00d6-3e8e-9ad3-2ed6cf0d0cfe> /usr/lib/system/libdispatch.dylib
       0x18c43a000 -        0x18c43a97f  libsystem_kernel.dylib <6d6644d3-3db3-34c4-b1e3-c675ec5360f0> /usr/lib/system/libsystem_kernel.dylib
       0x18c473000 -        0x18c473ae3  libsystem_pthread.dylib <886caca0-5762-3640-8db2-3fa3b911c062> /usr/lib/system/libsystem_pthread.dylib
       0x18c4d8000 -        0x18c4d98ef  com.apple.CoreFoundation (6.9 - 1953.1) <f4ff83fc-e62c-30b4-b3a9-876c8a1fd595> /System/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation
       0x18ec52000 -        0x18ec5414b  com.apple.security (7.0 - 60420.40.34.0.1) <50b2463b-d0e6-3e34-95ae-8a01c03bd401> /System/Library/Frameworks/Security.framework/Versions/A/Security
       0x1936c2000 -        0x1936c3bc3  com.apple.analyticsd (1.0 - 1) <44fd2809-7e67-399b-98fe-2bc3761eea9c> /System/Library/PrivateFrameworks/CoreAnalytics.framework/Versions/A/CoreAnalytics
       0x1958fd000 -        0x1958fe853  com.apple.CoreMedia (1.0 - 3000.13.1.4.1) <1a9b60c1-12eb-3e1d-904c-7370b5dec557> /System/Library/Frameworks/CoreMedia.framework/Versions/A/CoreMedia
       0x19919a000 -        0x19919bf1f  com.apple.VideoToolbox (1.0 - 3000.13.1.4.1) <1545b5a7-28e5-3c01-9664-7e5f0bded92b> /System/Library/Frameworks/VideoToolbox.framework/Versions/A/VideoToolbox
```
### Notify maintainers
@Enzime @maxeaubrey

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"aarch64-darwin"`
 - host os: `Darwin 22.1.0, macOS 13.0.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.11.0`
 - channels(lstrojny): `"darwin"`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/201757
