From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] openjdk{11,12,13,14}: disable JavaFX by default
Date: Tue, 06 Dec 2022 10:58:44 +0000
Message-ID: <203958.c1339144397@nixpkgs.nixlore.dev>
In-Reply-To: <203958@nixpkgs.nixlore.dev>
References: <203958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203958#issuecomment-1339144397
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't know if this this issue is directly caused by this PR but `pdfsam-basic` is now broken:
> ```
> ❮ nix shell nixpkgs#pdfsam-basic
> 
> ❯ pdfsam-basic          
> Dec 06, 2022 10:51:03 AM com.sun.javafx.application.PlatformImpl startup
> WARNING: Unsupported JavaFX configuration: classes were loaded from 'unnamed module @753f5ceb'
> Loading library glassgtk3 from resource failed: java.lang.UnsatisfiedLinkError: /home/gaetan/.openjfx/cache/17.0.2-ea/libglassgtk3.so: libXtst.so.6: cannot open shared object file: No such file or directory
> java.lang.UnsatisfiedLinkError: /home/gaetan/.openjfx/cache/17.0.2-ea/libglassgtk3.so: libXtst.so.6: cannot open shared object file: No such file or directory
> 	at java.base/java.lang.ClassLoader$NativeLibrary.load0(Native Method)
> 	at java.base/java.lang.ClassLoader$NativeLibrary.load(ClassLoader.java:2445)
> 	at java.base/java.lang.ClassLoader$NativeLibrary.loadLibrary(ClassLoader.java:2501)
> 	at java.base/java.lang.ClassLoader.loadLibrary0(ClassLoader.java:2700)
> 	at java.base/java.lang.ClassLoader.loadLibrary(ClassLoader.java:2630)
> 	at java.base/java.lang.Runtime.load0(Runtime.java:768)
> 	at java.base/java.lang.System.load(System.java:1837)
> 	at com.sun.glass.utils.NativeLibLoader.installLibraryFromResource(NativeLibLoader.java:217)
> 	at com.sun.glass.utils.NativeLibLoader.loadLibraryFromResource(NativeLibLoader.java:197)
> 	at com.sun.glass.utils.NativeLibLoader.loadLibraryInternal(NativeLibLoader.java:138)
> 	at com.sun.glass.utils.NativeLibLoader.loadLibrary(NativeLibLoader.java:54)
> 	at com.sun.glass.ui.gtk.GtkApplication.lambda$new$6(GtkApplication.java:195)
> 	at java.base/java.security.AccessController.doPrivileged(Native Method)
> 	at com.sun.glass.ui.gtk.GtkApplication.<init>(GtkApplication.java:179)
> 	at com.sun.glass.ui.gtk.GtkPlatformFactory.createApplication(GtkPlatformFactory.java:41)
> 	at com.sun.glass.ui.Application.run(Application.java:146)
> 	at com.sun.javafx.tk.quantum.QuantumToolkit.startup(QuantumToolkit.java:291)
> 	at com.sun.javafx.application.PlatformImpl.startup(PlatformImpl.java:293)
> 	at com.sun.javafx.application.PlatformImpl.startup(PlatformImpl.java:163)
> 	at com.sun.javafx.application.LauncherImpl.startToolkit(LauncherImpl.java:659)
> 	at com.sun.javafx.application.LauncherImpl.launchApplication1(LauncherImpl.java:679)
> 	at com.sun.javafx.application.LauncherImpl.lambda$launchApplication$2(LauncherImpl.java:196)
> 	at java.base/java.lang.Thread.run(Thread.java:829)
> Exception in thread "main" java.lang.RuntimeException: java.lang.UnsatisfiedLinkError: no glassgtk3 in java.library.path: [.]
> 	at com.sun.javafx.tk.quantum.QuantumToolkit.startup(QuantumToolkit.java:301)
> 	at com.sun.javafx.application.PlatformImpl.startup(PlatformImpl.java:293)
> 	at com.sun.javafx.application.PlatformImpl.startup(PlatformImpl.java:163)
> 	at com.sun.javafx.application.LauncherImpl.startToolkit(LauncherImpl.java:659)
> 	at com.sun.javafx.application.LauncherImpl.launchApplication1(LauncherImpl.java:679)
> 	at com.sun.javafx.application.LauncherImpl.lambda$launchApplication$2(LauncherImpl.java:196)
> 	at java.base/java.lang.Thread.run(Thread.java:829)
> Caused by: java.lang.UnsatisfiedLinkError: no glassgtk3 in java.library.path: [.]
> 	at java.base/java.lang.ClassLoader.loadLibrary(ClassLoader.java:2673)
> 	at java.base/java.lang.Runtime.loadLibrary0(Runtime.java:830)
> 	at java.base/java.lang.System.loadLibrary(System.java:1873)
> 	at com.sun.glass.utils.NativeLibLoader.loadLibraryInternal(NativeLibLoader.java:166)
> 	at com.sun.glass.utils.NativeLibLoader.loadLibrary(NativeLibLoader.java:54)
> 	at com.sun.glass.ui.gtk.GtkApplication.lambda$new$6(GtkApplication.java:195)
> 	at java.base/java.security.AccessController.doPrivileged(Native Method)
> 	at com.sun.glass.ui.gtk.GtkApplication.<init>(GtkApplication.java:179)
> 	at com.sun.glass.ui.gtk.GtkPlatformFactory.createApplication(GtkPlatformFactory.java:41)
> 	at com.sun.glass.ui.Application.run(Application.java:146)
> 	at com.sun.javafx.tk.quantum.QuantumToolkit.startup(QuantumToolkit.java:291)
> 	... 6 more 
> ```
You can always manually re-enable `openjfx` like I did for `bisq-desktop`, but this will break soon after we deprecate `python27`.

The best fix is to change to `openjdk17`, but this doesn't work for every application.
