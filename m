From: "ohAitch" <ohAitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: magic-vlsi false build on macOS
Date: Mon, 30 Nov 2020 22:45:04 +0000
Message-ID: <105310.c736100852@nixpkgs.nixlore.dev>
In-Reply-To: <105310@nixpkgs.nixlore.dev>
References: <105310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105310#issuecomment-736100852
X-GitHub-Login: ohAitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`cairo = pkgs.cairo.override { x11Support = true; };` seems to get _further_, the dylib builds but then segfaults on start. (Or successfully starts if graphical mode is unset-ish with `-d NULL`, but then the main window unsurprisingly doesn't display much.)
I'm not completely clear on the difference between XQuartz and X11; I do notice it shows up as a separate `Wish` "application", unlike the results of connecting to XQuartz from docker.

Trace with `-d X11`:

```
Crashed Thread:        0  Dispatch queue: com.apple.main-thread

Exception Type:        EXC_BAD_ACCESS (SIGSEGV)
Exception Codes:       KERN_INVALID_ADDRESS at 0x0000000000000050
Exception Note:        EXC_CORPSE_NOTIFY

Termination Signal:    Segmentation fault: 11
Termination Reason:    Namespace SIGNAL, Code 0xb
Terminating Process:   exc handler [85685]

VM Regions Near 0x50:
--> 
    __TEXT                 000000010d64c000-000000010d64f000 [   12K] r-x/r-x SM=COW  /Volumes/VOLUME/*/*.6

Thread 0 Crashed:: Dispatch queue: com.apple.main-thread
0   libX11.6.dylib                	0x0000000113f8f6b2 XDefaultColormap + 18
1   tclmagic.dylib                	0x00000001132fb499 GrTkInit + 169
2   tclmagic.dylib                	0x00000001132fcf7f x11SetDisplay + 799
3   tclmagic.dylib                	0x00000001132f1aa1 GrSetDisplay + 881
4   tclmagic.dylib                	0x000000011334ae8f mainInitAfterArgs + 367
5   tclmagic.dylib                	0x00000001133d5e5d _magic_initialize + 429
6   libtcl8.6.dylib               	0x000000010d7b4c43 TclInvokeStringCommand + 121
7   libtcl8.6.dylib               	0x000000010d7b6378 TclNRRunCallbacks + 79
8   libtcl8.6.dylib               	0x000000010d8429f2 SlaveEval + 139
9   libtcl8.6.dylib               	0x000000010d8405d8 NRInterpCmd + 2001
10  libtcl8.6.dylib               	0x000000010d7b6378 TclNRRunCallbacks + 79
11  libtcl8.6.dylib               	0x000000010d7b75bf TclEvalEx + 1995
12  libtcl8.6.dylib               	0x000000010d8574f8 Tcl_FSEvalFileEx + 596
13  libtk8.6.dylib                	0x000000010d675761 Tk_MainEx + 888
14  wish                          	0x000000010d64e44d main + 47
15  libdyld.dylib                 	0x00007fff6bde9cc9 start + 1
```

Trace with `-d OGL`:

```
Crashed Thread:        0  Dispatch queue: com.apple.main-thread

Exception Type:        EXC_BAD_ACCESS (SIGSEGV)
Exception Codes:       EXC_I386_GPFLT
Exception Note:        EXC_CORPSE_NOTIFY

Termination Signal:    Segmentation fault: 11
Termination Reason:    Namespace SIGNAL, Code 0xb
Terminating Process:   exc handler [85634]

Thread 0 Crashed:: Dispatch queue: com.apple.main-thread
0   libX11.6.dylib                	0x00000001160f9ac3 _XFlush + 51
1   libX11.6.dylib                	0x00000001160fae33 _XGetRequest + 51
2   libX11.6.dylib                	0x00000001160ef9f2 XQueryExtension + 82
3   libX11.6.dylib                	0x00000001160e2c12 XInitExtension + 50
4   libGL.1.dylib                 	0x000000011621e1c8 __glXInitialize + 152
5   libGL.1.dylib                 	0x000000011621bbb4 glXChooseVisual + 68
6   tclmagic.dylib                	0x0000000115457e1d GrTOGLInit + 141
7   tclmagic.dylib                	0x000000011545928c oglSetDisplay + 812
8   tclmagic.dylib                	0x0000000115449aa1 GrSetDisplay + 881
9   tclmagic.dylib                	0x00000001154a2e8f mainInitAfterArgs + 367
10  tclmagic.dylib                	0x000000011552de5d _magic_initialize + 429
11  libtcl8.6.dylib               	0x000000010f9a9c43 TclInvokeStringCommand + 121
12  libtcl8.6.dylib               	0x000000010f9ab378 TclNRRunCallbacks + 79
13  libtcl8.6.dylib               	0x000000010fa379f2 SlaveEval + 139
14  libtcl8.6.dylib               	0x000000010fa355d8 NRInterpCmd + 2001
15  libtcl8.6.dylib               	0x000000010f9ab378 TclNRRunCallbacks + 79
16  libtcl8.6.dylib               	0x000000010f9ac5bf TclEvalEx + 1995
17  libtcl8.6.dylib               	0x000000010fa4c4f8 Tcl_FSEvalFileEx + 596
18  libtk8.6.dylib                	0x000000010f86c761 Tk_MainEx + 888
19  wish                          	0x000000010f84544d main + 47
20  libdyld.dylib                 	0x00007fff6bde9cc9 start + 1
```

`-d cairo` seems… not to be supported, which is weird since `configure` lists it as enabled and it's the part that got changed from not compiling to compiling 🤷
