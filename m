From: "ezracelli" <ezracelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DaVinci Resolve Studio 18 Beta
Date: Thu, 16 Mar 2023 19:42:39 +0000
Message-ID: <169901.c1472640410@nixpkgs.nixlore.dev>
In-Reply-To: <169901@nixpkgs.nixlore.dev>
References: <169901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169901#issuecomment-1472640410
X-GitHub-Login: ezracelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seeing the same "segfault on start" behavior using a private flake: https://gitlab.ezracelli.dev/ezra/davinci-resolve.nix

* I'm able to open the welcome window (running `/opt/resolve/Onboarding/DaVinci_Resolve_Welcome`) no problem, so doesn't seem like a Qt issue.
* I have an AMD RX 570, and I'm using `amdgpu` (mesa) + `rocm`, so the segfault is likely an incompatibility with those drivers &mdash; DaVinci Resolve notoriously [only supports the closed-source `amdgpu-pro` driver](https://wiki.archlinux.org/title/DaVinci_Resolve), which unfortunately is broken at the moment: #78031

stdout
<pre>`ActCCMessage Already in Table: Code= c005, Mode= 13, Level=  1, CmdKey= -1, Option= 0
ActCCMessage Already in Table: Code= c006, Mode= 13, Level=  1, CmdKey= -1, Option= 0
ActCCMessage Already in Table: Code= c007, Mode= 13, Level=  1, CmdKey= -1, Option= 0
ActCCMessage Already in Table: Code= 2282, Mode=  0, Level=  0, CmdKey= 8, Option= 0
PnlMsgActionStringAdapter Already in Table: Code= 615e, Mode=  0, Level=  0, CmdKey= -1, Option= 0
log4cxx: No appender could be found for logger (BtCommon).
log4cxx: Please initialize the log4cxx system properly.
18.1.4.0009 Linux/Clang x86_64
Main thread starts: 4D4A37C0
log4cxx: setFile(./logs/rollinglog.txt,true) call failed.
log4cxx: IO Exception : status code = 30
0x7f664d4a37c0 | Undefined            | INFO  | 2023-03-16 15:31:50,796 | --------------------------------------------------------------------------------
log4cxx: No output stream or file set for the appender named [RollLogAppender].
0x7f664d4a37c0 | Undefined            | INFO  | 2023-03-16 15:31:50,796 | Loaded log config from /home/ezra/.local/share/DaVinciResolve/configs/log-conf.xml
0x7f664d4a37c0 | Undefined            | INFO  | 2023-03-16 15:31:50,796 | --------------------------------------------------------------------------------
[1]    1037242 segmentation fault (core dumped)  NIXPKGS_ALLOW_UNFREE=1 nix run --impure .`</pre>

`ResolveDebug.txt`
<pre>`0x7f664d4a37c0 | Main                 | INFO  | 2023-03-16 15:31:50,796 | Running DaVinci Resolve v18.1.4.0009 (Linux/Clang x86_64)
0x7f664d4a37c0 | Main                 | INFO  | 2023-03-16 15:31:50,796 | BMD_BUILD_UUID 846cf0da-688f-4287-bda1-17a2a690a64a
0x7f664d4a37c0 | Main                 | INFO  | 2023-03-16 15:31:50,796 | BMD_GIT_COMMIT 80fd92c195f045f2f76acf506a6424b0b1ef94bd
0x7f664d4a37c0 | GPUDetect            | INFO  | 2023-03-16 15:31:50,797 | Starting GPUDetect 1.2_3-a1
0x7f664d4a37c0 | GPUDetect            | ERROR | 2023-03-16 15:31:50,844 | X11 logs not found.
0x7f664d4a37c0 | GPUDetect            | ERROR | 2023-03-16 15:31:50,844 | No Main Display GPU found and no monitors found to match, defaulting to gpu:c7456a8e.5769e22a.
0x7f664d4a37c0 | GPUDetect            | INFO  | 2023-03-16 15:31:50,844 | Done in 47 ms.
0x7f664d4a37c0 | GPUDetect            | INFO  | 2023-03-16 15:31:50,844 | Detected System:
0x7f664d4a37c0 | GPUDetect            | INFO  | 2023-03-16 15:31:50,844 |   - OS: Linux NixOS 23.05 (Stoat)
0x7f664d4a37c0 | GPUDetect            | INFO  | 2023-03-16 15:31:50,844 |   - Model: ASUSTeK PRIME X470-PRO
0x7f664d4a37c0 | GPUDetect            | INFO  | 2023-03-16 15:31:50,844 |   - System ID: 6f5847abe3e0450fb7b4e51bf055eb81
0x7f664d4a37c0 | GPUDetect            | INFO  | 2023-03-16 15:31:50,844 |   - CPU: AMD Ryzen 7 2700X Eight-Core, 16 threads, x86-64
0x7f664d4a37c0 | GPUDetect            | INFO  | 2023-03-16 15:31:50,844 |   - RAM: 6.3 GiB used of 31.3 GiB
0x7f664d4a37c0 | GPUDetect            | INFO  | 2023-03-16 15:31:50,844 | Detected 1 GPUs:
0x7f664d4a37c0 | GPUDetect            | INFO  | 2023-03-16 15:31:50,845 |   - "AMD Radeon RX 570 Series" (gpu:c7456a8e.5769e22a) <- Main Display GPU
0x7f664d4a37c0 | GPUDetect            | INFO  | 2023-03-16 15:31:50,845 |     Discrete, 96 MiB used of 4 GiB VRAM, PCI:9:0
0x7f664d4a37c0 | GPUDetect            | INFO  | 2023-03-16 15:31:50,845 |     Matches: OpenCL
0x7f664d4a37c0 | GPUDetect            | INFO  | 2023-03-16 15:31:50,845 | Detected 1 monitors:
0x7f664d4a37c0 | Main.GPUConfig       | INFO  | 2023-03-16 15:31:50,845 | Compute API set to automatic, defaulting to OpenCL.
0x7f664d4a37c0 | Main.GPUConfig       | INFO  | 2023-03-16 15:31:50,845 | Selected compute API: OpenCL
0x7f664d4a37c0 | Main.GPUConfig       | INFO  | 2023-03-16 15:31:50,845 | Automatic GPU Selection:
0x7f664d4a37c0 | Main.GPUConfig       | INFO  | 2023-03-16 15:31:50,845 |   - "AMD Radeon RX 570 Series" (gpu:c7456a8e.5769e22a)
0x7f664d4a37c0 | IO                   | INFO  | 2023-03-16 15:31:50,845 | RED InitializeSdk with library path at /nix/store/8bak3z76zspb23x2rgwqpx6bq8ashlzp-davinci-resolve-18.1.4/opt/resolve/libs
0x7f664d4a37c0 | IO                   | INFO  | 2023-03-16 15:31:50,876 | R3DAPI 8.3.1-52407 (20220725 Lx64S) R3DSDK 8.3.1-52407 (20220725 Lx64D C3B1) RED OPENCL 8.3.1-52408 (20220725) [/nix/store/8bak3z76zspb23x2rgwqpx6bq8ashlzp-davinci-resolve-18.1.4/opt/resolve/libs/] init is successful
0x7f664d4a37c0 | Main                 | INFO  | 2023-03-16 15:31:50,876 | 0 RED rocket cards available
libDeckLinkAPI.so: cannot open shared object file: No such file or directory
0x7f664d4a37c0 | Main                 | INFO  | 2023-03-16 15:31:50,876 | Decklink model name: '', version: ''
0x7f664d4a37c0 | DVIP                 | INFO  | 2023-03-16 15:31:50,876 | DVIP release/18.1.4 build 3 (f560aa1c36308c3d704018aa42c2f14b4e798037). Release, version 18.1.4.
0x7f660cbee640 | IO                   | INFO  | 2023-03-16 15:31:50,877 | Using DNxHR library v2.7.3.27r
0x7f660a1ff640 | SyManager            | ERROR | 2023-03-16 15:31:50,920 | GetProjectLibraries() - Access token is empty
0x7f660d3ef640 | Fusion               | INFO  | 2023-03-16 15:31:50,963 | Fusion Build: 579c8f0b_0002 (Feb 22 2023 23:22:21)
0x7f65fe1f6640 | Fusion               | INFO  | 2023-03-16 15:31:50,969 | fusionsystem: = "/nix/store/8bak3z76zspb23x2rgwqpx6bq8ashlzp-davinci-resolve-18.1.4/opt/resolve/libs/Fusion/libfusionsystem.so"
0x7f660cbee640 | IO                   | INFO  | 2023-03-16 15:31:50,969 | IO codec library load completed in 92 ms.
0x7f65fe1f6640 | Fusion               | INFO  | 2023-03-16 15:31:50,973 | FusionLibs: = "/nix/store/8bak3z76zspb23x2rgwqpx6bq8ashlzp-davinci-resolve-18.1.4/opt/resolve/libs/Fusion/"
0x7f65fe1f6640 | Fusion               | INFO  | 2023-03-16 15:31:50,973 | UserData:   = "/home/ezra/.local/share/DaVinciResolve/Fusion"
0x7f65fe1f6640 | Fusion               | INFO  | 2023-03-16 15:31:50,973 | Profiles:   = "UserData:Profiles/"
Attribute Qt::AA_ShareOpenGLContexts must be set before QCoreApplication is created.
0x7f65eda5c640 | DbCommon2            | INFO  | 2023-03-16 15:31:51,057 | Loading dblist file: /home/ezra/.local/share/DaVinciResolve/configs/.dblist
QIODevice::read (QFile, "/home/ezra/.local/share/DaVinciResolve/configs/.activedb"): device not open
UiCss::Parser - Failed to load file  ":/Stylesheet/FairlightWidgets"
0x7f664d4a37c0 | Main                 | INFO  | 2023-03-16 15:31:51,087 | Finished loading Application style sheet
0x7f664d4a37c0 | Main                 | INFO  | 2023-03-16 15:31:51,098 | Show splash screen
0x7f664d4a37c0 | Main                 | INFO  | 2023-03-16 15:31:51,098 | Show splash screen message: Starting Up
sh: line 1: python2: command not found
Local.Speed.Debug switched OFF - ''
0x7f65dc078640 | LeManager            | INFO  | 2023-03-16 15:31:51,219 | 521, 29
0x7f664d4a37c0 | BtCommon             | INFO  | 2023-03-16 15:31:51,219 | Memory config: reserved=6003M pinned=4000M log=0
0x7f664d4a37c0 | BtCommon             | INFO  | 2023-03-16 15:31:51,219 | Using default pooled memory manager
0x7f65db877640 | BtCommon             | INFO  | 2023-03-16 15:31:51,219 | BtResourceManager Process Thread Started
0x7f664d4a37c0 | IO                   | INFO  | 2023-03-16 15:31:51,222 | Setting codec capacity (0)
0x7f664d4a37c0 | SyManager            | INFO  | 2023-03-16 15:31:51,223 | Total: 20, NumDtThreads: 8, NumComms: 0, NumSites: 1

0x7f664d4a37c0 | SyManager            | INFO  | 2023-03-16 15:31:51,223 | Lookaheads -> playback = 20, record = 20, stop = 2

Sy High Command Handler Thread ----- (140075417941568)
SY high priority cmd handler thread starts: D9873640
Sy Low Command Handler Thread ----- (140075409548864)
SY low priority cmd handler thread starts: D9072640
Sy Data Handler Thread ----- (140075401156160)
SY data handler thread starts: D8871640
Gs High Command Handler Thread ----- (140075375978048)
GS high priority cmd handler thread starts: D706E640
Gs Low Command Handler Thread ----- (140075367585344)
GS low priority cmd handler thread starts: D686D640
0x7f65d606c640 | GsManager            | INFO  | 2023-03-16 15:31:51,224 | Gs Processor Thread ----- (140075359192640)

GS processor thread starts: D606C640
Dp High Command Handler Thread ----- (140075350799936)
Local.Speed.Verbose switched OFF - ''
DP high priority cmd handler thread starts: D586B640
Dp Low Command Handler Thread ----- (140075342407232)
DP low priority cmd handler thread starts: D506A640
0x7f65d786f640 | SyManager            | ERROR | 2023-03-16 15:31:51,224 | Failed to connect to panel socket
Dt High Command Handler Thread ----- (140075334014528)
DT high priority cmd handler thhread starts: D4869640
0x7f65d786f640 | SyManager            | ERROR | 2023-03-16 15:31:51,224 | DRIVER: open /var/tmp/davinci_socket failed
Dt Low Command Handler Thread ----- (140075325621824)
DT low priority cmd handler thread starts: D4068640
0x7f664d4a37c0 | DtManager            | INFO  | 2023-03-16 15:31:51,224 | Using 8 generic IO threads
0x7f65d3867640 | DtManager            | INFO  | 2023-03-16 15:31:51,224 | Dt Data Handler Thread Started
DT data handler thread starts: D3867640
0x7f664d4a37c0 | DtManager            | INFO  | 2023-03-16 15:31:51,224 | Total of 16 IO threads (including 8 generic and 8 Red decode threads)
0x7f65d3066640 | DtManager            | INFO  | 2023-03-16 15:31:51,224 | Dt Worker Thread Started
0x7f65d2865640 | DtManager            | INFO  | 2023-03-16 15:31:51,224 | Dt Worker Thread Started
0x7f65d2064640 | DtManager            | INFO  | 2023-03-16 15:31:51,224 | Dt Worker Thread Started
0x7f65cf05e640 | DtManager            | INFO  | 2023-03-16 15:31:51,224 | Dt Worker Thread Started
0x7f65ce85d640 | DtManager            | INFO  | 2023-03-16 15:31:51,224 | Dt Worker Thread Started
0x7f65d0861640 | DtManager            | INFO  | 2023-03-16 15:31:51,224 | Dt Worker Thread Started
0x7f65d0060640 | DtManager            | INFO  | 2023-03-16 15:31:51,224 | Dt Worker Thread Started
0x7f65cf85f640 | DtManager            | INFO  | 2023-03-16 15:31:51,224 | Dt Worker Thread Started
0x7f65cd05a640 | DtManager            | INFO  | 2023-03-16 15:31:51,224 | Dt Worker Thread Started
0x7f65d1062640 | DtManager            | INFO  | 2023-03-16 15:31:51,224 | Dt Worker Thread Started
0x7f65ce05c640 | DtManager            | INFO  | 2023-03-16 15:31:51,224 | Dt Worker Thread Started
0x7f65cd85b640 | DtManager            | INFO  | 2023-03-16 15:31:51,224 | Dt Worker Thread Started
0x7f65d1863640 | DtManager            | INFO  | 2023-03-16 15:31:51,224 | Dt Worker Thread Started
0x7f65cc859640 | DtManager            | INFO  | 2023-03-16 15:31:51,224 | Dt Worker Thread Started
0x7f65cc058640 | DtManager            | INFO  | 2023-03-16 15:31:51,224 | Dt Worker Thread Started
Ls High Command Handler Thread ----- (140075157767744)
0x7f65cb857640 | DtManager            | INFO  | 2023-03-16 15:31:51,224 | Dt Worker Thread Started
Ls Low Command Handler Thread ----- (140075149375040)
LS low priority cmd handler thread starts: C9853640
Ls Data Handler Thread ----- (140075140982336)
0x7f65ca855640 | DtManager            | INFO  | 2023-03-16 15:31:51,224 | Dt Worker Thread Started
Ls High Command Handler Thread ----- (140075132589632)
LS data handler thread starts: C9052640
0x7f65cb056640 | DtManager            | INFO  | 2023-03-16 15:31:51,225 | Dt Worker Thread Started
Ls Low Command Handler Thread ----- (140075124196928)
LS low priority cmd handler thread starts: C8050640
Ls Data Handler Thread ----- (140075115804224)
LS data handler thread starts: C784F640
Ls High Command Handler Thread ----- (140075107411520)
Ls Low Command Handler Thread ----- (140075099018816)
LS low priority cmd handler thread starts: C684D640
Ls Data Handler Thread ----- (140075090626112)
Mem Data Transmitter Thread ----- (140075082233408)
0x7f664d4a37c0 | Main                 | INFO  | 2023-03-16 15:31:51,225 | Show splash screen message: Loading Project Libraries
Mem data transmitter thread starts: C584B640
0x7f664d4a37c0 | Main                 | INFO  | 2023-03-16 15:31:51,226 | Show splash screen message: Initializing system components
0x7f664d4a37c0 | Main                 | INFO  | 2023-03-16 15:31:51,227 | Show splash screen message: Loading video codecs
0x7f65c604c640 | GPU.MultiBoardMgr    | INFO  | 2023-03-16 15:31:51,227 | Let There Be OpenCL Light!
0x7f664d4a37c0 | Main                 | INFO  | 2023-03-16 15:31:51,227 | Show splash screen message: Loading video plugins
0x7f664d4a37c0 | UI.GLContext         | INFO  | 2023-03-16 15:31:51,255 | Creating shared OpenGL context for this thread (1 total).
0x7f664d4a37c0 | UI.GLContext         | INFO  | 2023-03-16 15:31:51,257 | Initialized OpenGL 4.6 (requested 2.0) on device 'AMD AMD Radeon RX 570 Series (polaris10, LLVM 15.0.7, DRM 3.49, 6.1.18)'
0x7f664d4a37c0 | Main                 | INFO  | 2023-03-16 15:31:51,257 | Show splash screen message: Loading Fairlight Engine
0x7f65c604c640 | GPU.MultiBoardMgr    | INFO  | 2023-03-16 15:31:51,257 | Initializing OpenCL board manager for Main Display GPU gpu:c7456a8e.5769e22a.
0x7f65c2c47640 | UI.GLContext         | INFO  | 2023-03-16 15:31:51,257 | Creating shared OpenGL context for this thread (2 total).
0x7f664d4a37c0 | FairlightLoader      | ERROR | 2023-03-16 15:31:51,257 | Failed to load Fairlight dynamic library
0x7f664d4a37c0 | Main                 | INFO  | 2023-03-16 15:31:51,257 | Close splash screen
0x7f664d4a37c0 | Main                 | INFO  | 2023-03-16 15:31:51,258 | Starting terminate sequence by calling g_MainTerm
0x7f664d4a37c0 | Main                 | INFO  | 2023-03-16 15:31:51,258 | Closing components
0x7f664d4a37c0 | UI                   | INFO  | 2023-03-16 15:31:51,258 | Audio thread terminated.
0x7f664d4a37c0 | Main                 | INFO  | 2023-03-16 15:31:51,258 | g_MainTerm: BtStartupShutdownControl.Shutdown() - begin
/nix/store/8bak3z76zspb23x2rgwqpx6bq8ashlzp-davinci-resolve-18.1.4/opt/resolve/bin/BlackmagicRawAPI/libBlackmagicRawAPI.so: cannot open shared object file: No such file or directory
/nix/store/8bak3z76zspb23x2rgwqpx6bq8ashlzp-davinci-resolve-18.1.4/opt/resolve/bin/libBlackmagicRawAPI.so: cannot open shared object file: No such file or directory
SY panel handler thread starts: D786F640
Exit SY panel handler
0x7f660cbee640 | IO                   | INFO  | 2023-03-16 15:31:51,334 | IO codec initialization completed in 107 ms.
0x7f65d9072640 | SyManager            | INFO  | 2023-03-16 15:31:51,336 | Exit SY low priority cmd handler
0x7f65d9873640 | SyManager            | INFO  | 2023-03-16 15:31:51,336 | Exit SY high priority cmd handler
Exit SY data handler
0x7f65c2c47640 | DVIP                 | INFO  | 2023-03-16 15:31:51,358 | Created OpenCL context for devices gpu:c7456a8e.5769e22a
0x7f664d4a37c0 | Main                 | INFO  | 2023-03-16 15:31:51,362 | SvcManager: SyManager.StopThreads() - end
Exit GS high priority cmd handler
Exit GS low priority cmd handler
0x7f65d606c640 | GsManager            | INFO  | 2023-03-16 15:31:51,362 | Exit GS process handler
0x7f664d4a37c0 | Main                 | INFO  | 2023-03-16 15:31:51,363 | SvcManager: GsManager.StopThreads() - end
0x7f664d4a37c0 | Main                 | INFO  | 2023-03-16 15:31:51,363 | SvcManager: DpManager.StopThreads() - end
0x7f65d506a640 | DpManager            | INFO  | 2023-03-16 15:31:51,363 | Exit DP low priority cmd handler
0x7f65d586b640 | DpManager            | INFO  | 2023-03-16 15:31:51,363 | Exit DP high priority cmd handler
0x7f65d4068640 | DtManager            | INFO  | 2023-03-16 15:31:51,363 | Exit DT low priority cmd handler
0x7f65d4869640 | DtManager            | INFO  | 2023-03-16 15:31:51,363 | Exit DT high priority cmd handler
0x7f65d3867640 | DtManager            | INFO  | 2023-03-16 15:31:51,379 | Exit DT data handler thread
0x7f65ca855640 | DtManager            | INFO  | 2023-03-16 15:31:51,389 | Exit DT worker thread
0x7f65d1863640 | DtManager            | INFO  | 2023-03-16 15:31:51,389 | Exit DT worker thread
0x7f65d0060640 | DtManager            | INFO  | 2023-03-16 15:31:51,389 | Exit DT worker thread
0x7f65d3066640 | DtManager            | INFO  | 2023-03-16 15:31:51,389 | Exit DT worker thread
0x7f65cc058640 | DtManager            | INFO  | 2023-03-16 15:31:51,389 | Exit DT worker thread
0x7f65d0861640 | DtManager            | INFO  | 2023-03-16 15:31:51,389 | Exit DT worker thread
0x7f65d1062640 | DtManager            | INFO  | 2023-03-16 15:31:51,389 | Exit DT worker thread
0x7f65cc859640 | DtManager            | INFO  | 2023-03-16 15:31:51,389 | Exit DT worker thread
0x7f65cb857640 | DtManager            | INFO  | 2023-03-16 15:31:51,389 | Exit DT worker thread
0x7f65ce05c640 | DtManager            | INFO  | 2023-03-16 15:31:51,389 | Exit DT worker thread
0x7f65cb056640 | DtManager            | INFO  | 2023-03-16 15:31:51,389 | Exit DT worker thread
0x7f65cf85f640 | DtManager            | INFO  | 2023-03-16 15:31:51,389 | Exit DT worker thread
0x7f65cd05a640 | DtManager            | INFO  | 2023-03-16 15:31:51,389 | Exit DT worker thread
0x7f65d2064640 | DtManager            | INFO  | 2023-03-16 15:31:51,389 | Exit DT worker thread
0x7f65d2865640 | DtManager            | INFO  | 2023-03-16 15:31:51,389 | Exit DT worker thread
0x7f65cf05e640 | DtManager            | INFO  | 2023-03-16 15:31:51,389 | Exit DT worker thread
0x7f65cd85b640 | DtManager            | INFO  | 2023-03-16 15:31:51,389 | Exit DT worker thread
0x7f65ce85d640 | DtManager            | INFO  | 2023-03-16 15:31:51,389 | Exit DT worker thread
0x7f664d4a37c0 | Main                 | INFO  | 2023-03-16 15:31:51,409 | SvcManager: DtManager.StopThreads() - end
0x7f65c9853640 | LsManager            | INFO  | 2023-03-16 15:31:51,409 | Exit LS low priority cmd handler
0x7f65ca054640 | LsManager            | INFO  | 2023-03-16 15:31:51,409 | Exit LS high priority cmd handler
0x7f65c2c47640 | DVIP                 | INFO  | 2023-03-16 15:31:51,657 | Opened cache "OpenCL" at "/home/ezra/.local/share/DaVinciResolve/DVIP/Cache/OpenCL.cache", version "2" matches. Total size 0.0 MiB.
0x7f65c2c47640 | GPU.SingleBoardMgr   | INFO  | 2023-03-16 15:31:51,668 | Board manager thread for "AMD Radeon RX 570 Series" (gpu:c7456a8e.5769e22a) is ready.
0x7f65c604c640 | UI.GLInterop         | INFO  | 2023-03-16 15:31:51,668 | OpenGL interop was initialized.
0x7f65c604c640 | UI.GLInterop         | INFO  | 2023-03-16 15:31:51,668 | OpenGL interop was initialized.
LS data handler thread starts: C604C640
0x7f65dc078640 | LeManager            | INFO  | 2023-03-16 15:31:51,720 | 522, 92
0x7f65bebff640 | Fusion               | INFO  | 2023-03-16 15:31:52,558 | 248 templates scanned in 0.09 secs
0x7f664d4a37c0 | Main                 | INFO  | 2023-03-16 15:31:53,415 | SvcManager: LsManager.StopThreads() - end
0x7f65c8050640 | LsManager            | INFO  | 2023-03-16 15:31:53,416 | Exit LS low priority cmd handler
0x7f65c8851640 | LsManager            | INFO  | 2023-03-16 15:31:53,416 | Exit LS high priority cmd handler
0x7f65c784f640 | LsManager            | INFO  | 2023-03-16 15:31:54,228 | Exit LS data handler
0x7f65c9052640 | LsManager            | INFO  | 2023-03-16 15:31:54,228 | Exit LS data handler
0x7f664d4a37c0 | Main                 | INFO  | 2023-03-16 15:31:54,244 | SvcManager: LsManager.StopThreads() - end
0x7f65c704e640 | LsManager            | INFO  | 2023-03-16 15:31:54,244 | Exit LS high priority cmd handler
0x7f65c684d640 | LsManager            | INFO  | 2023-03-16 15:31:54,244 | Exit LS low priority cmd handler
0x7f65c2c47640 | DVIP                 | INFO  | 2023-03-16 15:31:54,672 | Releasing last shared OpenCL shared context for devices gpu:c7456a8e.5769e22a
0x7f65c2c47640 | GPU.SingleBoardMgr   | INFO  | 2023-03-16 15:31:54,676 | Board manager thread for "AMD Radeon RX 570 Series" (gpu:c7456a8e.5769e22a) is done.
0x7f65c604c640 | LsManager            | INFO  | 2023-03-16 15:31:54,676 | Exit LS data handler
0x7f664d4a37c0 | Main                 | INFO  | 2023-03-16 15:31:54,696 | SvcManager: LsManager.StopThreads() - end
Exit memory data transmitter
Delete service manager
Delete cmd transmitter/receiver
Delete data transmitter/receiver
Delete remote cmd receiver
Delete remote data receiver
Exit SiteManager
0x7f664d4a37c0 | IO                   | INFO  | 2023-03-16 15:31:54,699 | RED FinalizeSdk
0x7f65db877640 | BtCommon             | INFO  | 2023-03-16 15:31:54,726 | Exit BtResourceManager Process Thread
0x7f664d4a37c0 | Main                 | INFO  | 2023-03-16 15:31:54,754 | g_MainTerm: BtStartupShutdownControl.Shutdown() - finished
0x7f664d4a37c0 | UI.GLContext         | INFO  | 2023-03-16 15:31:54,754 | Destroyed main OpenGL context.
0x7f664d4a37c0 | Main                 | INFO  | 2023-03-16 15:31:54,759 | Main thread exited successfully`</pre>

`coredumpctl info`
<pre>`           PID: 1037242 (chrootenv)
           UID: 1000 (ezra)
           GID: 100 (users)
        Signal: 11 (SEGV)
     Timestamp: Thu 2023-03-16 15:31:57 EDT (6min ago)
  Command Line: /nix/store/crhliq5g0fd1lqh9qlqdqpl612qf9gdv-chrootenv/bin/chrootenv /nix/store/0vzg1dw55nkyl3mzpl69vx5fyb38irwa-resolve-init /home/ezra/.../davinci-resolve.nix
    Executable: /nix/store/crhliq5g0fd1lqh9qlqdqpl612qf9gdv-chrootenv/bin/chrootenv
 Control Group: /user.slice/user-1000.slice/session-2.scope
          Unit: session-2.scope
         Slice: user-1000.slice
       Session: 2
     Owner UID: 1000 (ezra)
       Boot ID: a23d4c9883844eb198b74239cf623517
    Machine ID: 6f5847abe3e0450fb7b4e51bf055eb81
      Hostname: nixos
       Storage: /var/lib/systemd/coredump/core.chrootenv.1000.a23d4c9883844eb198b74239cf623517.1037242.1678995117000000.zst (present)
  Size on Disk: 29.6K
       Message: Process 1037242 (chrootenv) of user 1000 dumped core.

                Module libpcre2-8.so.0 without build-id.
                Module chrootenv without build-id.
                Stack trace of thread 1037242:
                #0  0x00007efd4783de2b kill (libc.so.6 + 0x3de2b)
                #1  0x0000000000401474 main (chrootenv + 0x1474)
                #2  0x00007efd4782924e __libc_start_call_main (libc.so.6 + 0x2924e)
                #3  0x00007efd47829309 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x29309)
                #4  0x0000000000401785 _start (chrootenv + 0x1785)
                ELF object binary architecture: AMD x86-64`</pre>
