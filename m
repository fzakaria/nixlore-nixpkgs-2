From: "dschrempf" <dschrempf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mediathekview: 13.8.0 -> 13.9.1
Date: Tue, 04 Oct 2022 07:43:34 +0000
Message-ID: <194125.c1266535225@nixpkgs.nixlore.dev>
In-Reply-To: <194125@nixpkgs.nixlore.dev>
References: <194125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194125#issuecomment-1266535225
X-GitHub-Login: dschrempf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The applications works flawlessly. I do get some suppressed Java errors on startup though. Not sure if we want to look into them:

- The first is a linker error: `libGL.so.1` is not found.
- The second is also a linker error: `libnotify.so.4` is not found.
- The third is about a GTK resize problem. I guess this is because I am using a tiling window manager.
```
(C) + mediathek
. Configuring for non-portable mode
Oct 04, 2022 9:38:34 AM com.sun.javafx.application.PlatformImpl startup
WARNING: Unsupported JavaFX configuration: classes were loaded from 'unnamed module @3bb50eaa'
Loading library prism_es2 from resource failed: java.lang.UnsatisfiedLinkError: /home/dominik/.openjfx/cache/19-ea+7/amd64/libprism_es2.so: libGL.so.1: cannot open shared object file: No such file or directory
java.lang.UnsatisfiedLinkError: /home/dominik/.openjfx/cache/19-ea+7/amd64/libprism_es2.so: libGL.so.1: cannot open shared object file: No such file or directory
	at java.base/jdk.internal.loader.NativeLibraries.load(Native Method)
	at java.base/jdk.internal.loader.NativeLibraries$NativeLibraryImpl.open(NativeLibraries.java:388)
	at java.base/jdk.internal.loader.NativeLibraries.loadLibrary(NativeLibraries.java:232)
	at java.base/jdk.internal.loader.NativeLibraries.loadLibrary(NativeLibraries.java:174)
	at java.base/java.lang.ClassLoader.loadLibrary(ClassLoader.java:2389)
	at java.base/java.lang.Runtime.load0(Runtime.java:755)
	at java.base/java.lang.System.load(System.java:1953)
	at com.sun.glass.utils.NativeLibLoader.installLibraryFromResource(NativeLibLoader.java:217)
	at com.sun.glass.utils.NativeLibLoader.loadLibraryFromResource(NativeLibLoader.java:197)
	at com.sun.glass.utils.NativeLibLoader.loadLibraryInternal(NativeLibLoader.java:138)
	at com.sun.glass.utils.NativeLibLoader.loadLibrary(NativeLibLoader.java:54)
	at com.sun.prism.es2.ES2Pipeline.lambda$static$0(ES2Pipeline.java:63)
	at java.base/java.security.AccessController.doPrivileged(AccessController.java:318)
	at com.sun.prism.es2.ES2Pipeline.<clinit>(ES2Pipeline.java:52)
	at java.base/java.lang.Class.forName0(Native Method)
	at java.base/java.lang.Class.forName(Class.java:375)
	at com.sun.prism.GraphicsPipeline.createPipeline(GraphicsPipeline.java:218)
	at com.sun.javafx.tk.quantum.QuantumRenderer$PipelineRunnable.init(QuantumRenderer.java:92)
	at com.sun.javafx.tk.quantum.QuantumRenderer$PipelineRunnable.run(QuantumRenderer.java:125)
	at java.base/java.lang.Thread.run(Thread.java:833)
. Programmstart: 2022-10-04T09:38:34.186644764
. Version: 13.9.1
. === Java Information ===
. Vendor: Eclipse Adoptium
. VMname: OpenJDK 64-Bit Server VM
. Version: 17.0.4.1
. Runtime Version: 17.0.4.1+1
. Maximum Memory: 3944 MB
. Operating System: Linux
. OS Version: 5.15.70
. OS Arch: amd64
. OS Dark Mode detection not supported
. OS Available Processors: 4
. Verzeichnis Einstellungen: /home/dominik/.mediathek3
. Konfig wurde gelesen!
. No custom font size found.
. failed to initialize libNotify
java.lang.UnsatisfiedLinkError: Unable to load library 'libnotify.so.4':
libnotify.so.4: cannot open shared object file: No such file or directory
libnotify.so.4: cannot open shared object file: No such file or directory
Native library (linux-x86-64/libnotify.so.4) not found in resource path (/nix/store/njq694vkf92msvbm6xrcrj7f2gbcmhzy-mediathekview-13.9.1/lib/MediathekView.jar)
	at com.sun.jna.NativeLibrary.loadLibrary(NativeLibrary.java:301) ~[MediathekView.jar:?]
	at com.sun.jna.NativeLibrary.getInstance(NativeLibrary.java:461) ~[MediathekView.jar:?]
	at com.sun.jna.Library$Handler.<init>(Library.java:192) ~[MediathekView.jar:?]
	at com.sun.jna.Native.load(Native.java:622) ~[MediathekView.jar:?]
	at es.blackleg.jlibnotify.core.DefaultLibNotifyLoader.load(DefaultLibNotifyLoader.java:49) ~[MediathekView.jar:?]
	at mediathek.tool.notification.LinuxNotificationCenter.<init>(LinuxNotificationCenter.java:17) ~[MediathekView.jar:?]
	at mediathek.x11.MediathekGuiX11.getNotificationCenter(MediathekGuiX11.java:49) ~[MediathekView.jar:?]
	at mediathek.mainwindow.MediathekGui.setupNotificationCenter(MediathekGui.java:293) ~[MediathekView.jar:?]
	at mediathek.mainwindow.MediathekGui.<init>(MediathekGui.java:196) ~[MediathekView.jar:?]
	at mediathek.x11.MediathekGuiX11.<init>(MediathekGuiX11.java:20) ~[MediathekView.jar:?]
	at mediathek.Main.getPlatformWindow(Main.java:560) ~[MediathekView.jar:?]
	at mediathek.Main.lambda$startGuiMode$3(Main.java:534) ~[MediathekView.jar:?]
	at java.awt.event.InvocationEvent.dispatch(InvocationEvent.java:318) ~[?:?]
	at java.awt.EventQueue.dispatchEventImpl(EventQueue.java:771) ~[?:?]
	at java.awt.EventQueue$4.run(EventQueue.java:722) ~[?:?]
	at java.awt.EventQueue$4.run(EventQueue.java:716) ~[?:?]
	at java.security.AccessController.doPrivileged(AccessController.java:399) ~[?:?]
	at java.security.ProtectionDomain$JavaSecurityAccessImpl.doIntersectionPrivilege(ProtectionDomain.java:86) ~[?:?]
	at java.awt.EventQueue.dispatchEvent(EventQueue.java:741) ~[?:?]
	at java.awt.EventDispatchThread.pumpOneEventForFilters(EventDispatchThread.java:203) ~[?:?]
	at java.awt.EventDispatchThread.pumpEventsForFilter(EventDispatchThread.java:124) ~[?:?]
	at java.awt.EventDispatchThread.pumpEventsForHierarchy(EventDispatchThread.java:113) ~[?:?]
	at java.awt.EventDispatchThread.pumpEvents(EventDispatchThread.java:109) ~[?:?]
	at java.awt.EventDispatchThread.pumpEvents(EventDispatchThread.java:101) ~[?:?]
	at java.awt.EventDispatchThread.run(EventDispatchThread.java:90) ~[?:?]
	Suppressed: java.lang.UnsatisfiedLinkError: libnotify.so.4: cannot open shared object file: No such file or directory
		at com.sun.jna.Native.open(Native Method) ~[MediathekView.jar:?]
		at com.sun.jna.NativeLibrary.loadLibrary(NativeLibrary.java:191) ~[MediathekView.jar:?]
		at com.sun.jna.NativeLibrary.getInstance(NativeLibrary.java:461) ~[MediathekView.jar:?]
		at com.sun.jna.Library$Handler.<init>(Library.java:192) ~[MediathekView.jar:?]
		at com.sun.jna.Native.load(Native.java:622) ~[MediathekView.jar:?]
		at es.blackleg.jlibnotify.core.DefaultLibNotifyLoader.load(DefaultLibNotifyLoader.java:49) ~[MediathekView.jar:?]
		at mediathek.tool.notification.LinuxNotificationCenter.<init>(LinuxNotificationCenter.java:17) ~[MediathekView.jar:?]
		at mediathek.x11.MediathekGuiX11.getNotificationCenter(MediathekGuiX11.java:49) ~[MediathekView.jar:?]
		at mediathek.mainwindow.MediathekGui.setupNotificationCenter(MediathekGui.java:293) ~[MediathekView.jar:?]
		at mediathek.mainwindow.MediathekGui.<init>(MediathekGui.java:196) ~[MediathekView.jar:?]
		at mediathek.x11.MediathekGuiX11.<init>(MediathekGuiX11.java:20) ~[MediathekView.jar:?]
		at mediathek.Main.getPlatformWindow(Main.java:560) ~[MediathekView.jar:?]
		at mediathek.Main.lambda$startGuiMode$3(Main.java:534) ~[MediathekView.jar:?]
		at java.awt.event.InvocationEvent.dispatch(InvocationEvent.java:318) ~[?:?]
		at java.awt.EventQueue.dispatchEventImpl(EventQueue.java:771) ~[?:?]
		at java.awt.EventQueue$4.run(EventQueue.java:722) ~[?:?]
		at java.awt.EventQueue$4.run(EventQueue.java:716) ~[?:?]
		at java.security.AccessController.doPrivileged(AccessController.java:399) ~[?:?]
		at java.security.ProtectionDomain$JavaSecurityAccessImpl.doIntersectionPrivilege(ProtectionDomain.java:86) ~[?:?]
		at java.awt.EventQueue.dispatchEvent(EventQueue.java:741) ~[?:?]
		at java.awt.EventDispatchThread.pumpOneEventForFilters(EventDispatchThread.java:203) ~[?:?]
		at java.awt.EventDispatchThread.pumpEventsForFilter(EventDispatchThread.java:124) ~[?:?]
		at java.awt.EventDispatchThread.pumpEventsForHierarchy(EventDispatchThread.java:113) ~[?:?]
		at java.awt.EventDispatchThread.pumpEvents(EventDispatchThread.java:109) ~[?:?]
		at java.awt.EventDispatchThread.pumpEvents(EventDispatchThread.java:101) ~[?:?]
		at java.awt.EventDispatchThread.run(EventDispatchThread.java:90) ~[?:?]
	Suppressed: java.lang.UnsatisfiedLinkError: libnotify.so.4: cannot open shared object file: No such file or directory
		at com.sun.jna.Native.open(Native Method) ~[MediathekView.jar:?]
		at com.sun.jna.NativeLibrary.loadLibrary(NativeLibrary.java:204) ~[MediathekView.jar:?]
		at com.sun.jna.NativeLibrary.getInstance(NativeLibrary.java:461) ~[MediathekView.jar:?]
		at com.sun.jna.Library$Handler.<init>(Library.java:192) ~[MediathekView.jar:?]
		at com.sun.jna.Native.load(Native.java:622) ~[MediathekView.jar:?]
		at es.blackleg.jlibnotify.core.DefaultLibNotifyLoader.load(DefaultLibNotifyLoader.java:49) ~[MediathekView.jar:?]
		at mediathek.tool.notification.LinuxNotificationCenter.<init>(LinuxNotificationCenter.java:17) ~[MediathekView.jar:?]
		at mediathek.x11.MediathekGuiX11.getNotificationCenter(MediathekGuiX11.java:49) ~[MediathekView.jar:?]
		at mediathek.mainwindow.MediathekGui.setupNotificationCenter(MediathekGui.java:293) ~[MediathekView.jar:?]
		at mediathek.mainwindow.MediathekGui.<init>(MediathekGui.java:196) ~[MediathekView.jar:?]
		at mediathek.x11.MediathekGuiX11.<init>(MediathekGuiX11.java:20) ~[MediathekView.jar:?]
		at mediathek.Main.getPlatformWindow(Main.java:560) ~[MediathekView.jar:?]
		at mediathek.Main.lambda$startGuiMode$3(Main.java:534) ~[MediathekView.jar:?]
		at java.awt.event.InvocationEvent.dispatch(InvocationEvent.java:318) ~[?:?]
		at java.awt.EventQueue.dispatchEventImpl(EventQueue.java:771) ~[?:?]
		at java.awt.EventQueue$4.run(EventQueue.java:722) ~[?:?]
		at java.awt.EventQueue$4.run(EventQueue.java:716) ~[?:?]
		at java.security.AccessController.doPrivileged(AccessController.java:399) ~[?:?]
		at java.security.ProtectionDomain$JavaSecurityAccessImpl.doIntersectionPrivilege(ProtectionDomain.java:86) ~[?:?]
		at java.awt.EventQueue.dispatchEvent(EventQueue.java:741) ~[?:?]
		at java.awt.EventDispatchThread.pumpOneEventForFilters(EventDispatchThread.java:203) ~[?:?]
		at java.awt.EventDispatchThread.pumpEventsForFilter(EventDispatchThread.java:124) ~[?:?]
		at java.awt.EventDispatchThread.pumpEventsForHierarchy(EventDispatchThread.java:113) ~[?:?]
		at java.awt.EventDispatchThread.pumpEvents(EventDispatchThread.java:109) ~[?:?]
		at java.awt.EventDispatchThread.pumpEvents(EventDispatchThread.java:101) ~[?:?]
		at java.awt.EventDispatchThread.run(EventDispatchThread.java:90) ~[?:?]
	Suppressed: java.io.IOException: Native library (linux-x86-64/libnotify.so.4) not found in resource path (/nix/store/njq694vkf92msvbm6xrcrj7f2gbcmhzy-mediathekview-13.9.1/lib/MediathekView.jar)
		at com.sun.jna.Native.extractFromResourcePath(Native.java:1145) ~[MediathekView.jar:?]
		at com.sun.jna.NativeLibrary.loadLibrary(NativeLibrary.java:275) ~[MediathekView.jar:?]
		at com.sun.jna.NativeLibrary.getInstance(NativeLibrary.java:461) ~[MediathekView.jar:?]
		at com.sun.jna.Library$Handler.<init>(Library.java:192) ~[MediathekView.jar:?]
		at com.sun.jna.Native.load(Native.java:622) ~[MediathekView.jar:?]
		at es.blackleg.jlibnotify.core.DefaultLibNotifyLoader.load(DefaultLibNotifyLoader.java:49) ~[MediathekView.jar:?]
		at mediathek.tool.notification.LinuxNotificationCenter.<init>(LinuxNotificationCenter.java:17) ~[MediathekView.jar:?]
		at mediathek.x11.MediathekGuiX11.getNotificationCenter(MediathekGuiX11.java:49) ~[MediathekView.jar:?]
		at mediathek.mainwindow.MediathekGui.setupNotificationCenter(MediathekGui.java:293) ~[MediathekView.jar:?]
		at mediathek.mainwindow.MediathekGui.<init>(MediathekGui.java:196) ~[MediathekView.jar:?]
		at mediathek.x11.MediathekGuiX11.<init>(MediathekGuiX11.java:20) ~[MediathekView.jar:?]
		at mediathek.Main.getPlatformWindow(Main.java:560) ~[MediathekView.jar:?]
		at mediathek.Main.lambda$startGuiMode$3(Main.java:534) ~[MediathekView.jar:?]
		at java.awt.event.InvocationEvent.dispatch(InvocationEvent.java:318) ~[?:?]
		at java.awt.EventQueue.dispatchEventImpl(EventQueue.java:771) ~[?:?]
		at java.awt.EventQueue$4.run(EventQueue.java:722) ~[?:?]
		at java.awt.EventQueue$4.run(EventQueue.java:716) ~[?:?]
		at java.security.AccessController.doPrivileged(AccessController.java:399) ~[?:?]
		at java.security.ProtectionDomain$JavaSecurityAccessImpl.doIntersectionPrivilege(ProtectionDomain.java:86) ~[?:?]
		at java.awt.EventQueue.dispatchEvent(EventQueue.java:741) ~[?:?]
		at java.awt.EventDispatchThread.pumpOneEventForFilters(EventDispatchThread.java:203) ~[?:?]
		at java.awt.EventDispatchThread.pumpEventsForFilter(EventDispatchThread.java:124) ~[?:?]
		at java.awt.EventDispatchThread.pumpEventsForHierarchy(EventDispatchThread.java:113) ~[?:?]
		at java.awt.EventDispatchThread.pumpEvents(EventDispatchThread.java:109) ~[?:?]
		at java.awt.EventDispatchThread.pumpEvents(EventDispatchThread.java:101) ~[?:?]
		at java.awt.EventDispatchThread.run(EventDispatchThread.java:90) ~[?:?]

(java:199339): Gtk-CRITICAL **: 09:38:37.275: gtk_window_resize: assertion 'height > 0' failed
. Could not set awtAppClassName
java.lang.reflect.InaccessibleObjectException: Unable to make field private static java.lang.String sun.awt.X11.XToolkit.awtAppClassName accessible: module java.desktop does not "opens sun.awt.X11" to unnamed module @3bb50eaa
	at java.lang.reflect.AccessibleObject.checkCanSetAccessible(AccessibleObject.java:354) ~[?:?]
	at java.lang.reflect.AccessibleObject.checkCanSetAccessible(AccessibleObject.java:297) ~[?:?]
	at java.lang.reflect.Field.checkCanSetAccessible(Field.java:178) ~[?:?]
	at java.lang.reflect.Field.setAccessible(Field.java:172) ~[?:?]
	at mediathek.x11.MediathekGuiX11.setupX11WindowManagerClassName(MediathekGuiX11.java:32) ~[MediathekView.jar:?]
	at mediathek.x11.MediathekGuiX11.<init>(MediathekGuiX11.java:21) ~[MediathekView.jar:?]
	at mediathek.Main.getPlatformWindow(Main.java:560) ~[MediathekView.jar:?]
	at mediathek.Main.lambda$startGuiMode$3(Main.java:534) ~[MediathekView.jar:?]
	at java.awt.event.InvocationEvent.dispatch(InvocationEvent.java:318) ~[?:?]
	at java.awt.EventQueue.dispatchEventImpl(EventQueue.java:771) ~[?:?]
	at java.awt.EventQueue$4.run(EventQueue.java:722) ~[?:?]
	at java.awt.EventQueue$4.run(EventQueue.java:716) ~[?:?]
	at java.security.AccessController.doPrivileged(AccessController.java:399) ~[?:?]
	at java.security.ProtectionDomain$JavaSecurityAccessImpl.doIntersectionPrivilege(ProtectionDomain.java:86) ~[?:?]
	at java.awt.EventQueue.dispatchEvent(EventQueue.java:741) ~[?:?]
	at java.awt.EventDispatchThread.pumpOneEventForFilters(EventDispatchThread.java:203) ~[?:?]
	at java.awt.EventDispatchThread.pumpEventsForFilter(EventDispatchThread.java:124) ~[?:?]
	at java.awt.EventDispatchThread.pumpEventsForHierarchy(EventDispatchThread.java:113) ~[?:?]
	at java.awt.EventDispatchThread.pumpEvents(EventDispatchThread.java:109) ~[?:?]
	at java.awt.EventDispatchThread.pumpEvents(EventDispatchThread.java:101) ~[?:?]
	at java.awt.EventDispatchThread.run(EventDispatchThread.java:90) ~[?:?]
```
