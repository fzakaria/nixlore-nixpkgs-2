From: "Ashe" <Ashe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Runelite cannot enable GPU plugin (AMD hardware?)
Date: Thu, 20 May 2021 20:02:25 +0000
Message-ID: <123827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123827
X-GitHub-Login: Ashe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The runelite package doesn't install necessary packages for using the GPU plugin and I don't really know how to get it working.

I have AMD hardware if that matters. It seems like it's looking for `/home/ashe/natives/linux-amd64/libgluegen_rt.so` which doesn't exist and isn't symlinked to anywhere. I've tried installing packages `jdk`, `javaPackages.jogl_2_3_2` and neither of these fixed it. I'm not a very advanced user of nix and wasn't really sure how to proceed.
```
2021-05-20 20:23:15 [main] INFO  net.runelite.client.RuneLite - RuneLite 1.7.8.1 (launcher version 2.0.0) starting up, args: none
2021-05-20 20:23:17 [Preloader] INFO  net.runelite.client.rs.ClientLoader - Using cached vanilla client
2021-05-20 20:23:17 [Preloader] INFO  net.runelite.client.rs.ClientLoader - Using cached patched client
2021-05-20 20:23:17 [Preloader] INFO  net.runelite.client.rs.ClientLoader - client-patch 1277117578.139
2021-05-20 20:23:18 [main] INFO  n.r.c.plugins.kourendlibrary.Library - Library is now reset
<... I deleted all the posts about other plugins ..>
2021-05-20 20:23:22 [Client] INFO  c.f.controller.DataHandler - initiating load
2021-05-20 20:23:22 [Client] INFO  c.f.db.TradePersister - flipping directory already exists so it's not being created
2021-05-20 20:23:22 [Client] INFO  c.f.controller.DataHandler - loading account wide data
2021-05-20 20:23:22 [Client] INFO  c.f.controller.DataHandler - successfully loaded account wide data
2021-05-20 20:23:22 [Client] INFO  c.f.controller.DataHandler - successfully loaded trades
2021-05-20 20:23:22 [Client] INFO  c.f.controller.FlippingPlugin - changing view to Accountwide
2021-05-20 20:23:22 [Client] INFO  c.f.jobs.WikiDataFetcherJob - started wiki fetching job
2021-05-20 20:23:23 [main] INFO  net.runelite.client.RuneLite - Client initialization took 7464ms. Uptime: 8484ms
2021-05-20 20:23:23 [pool-6-thread-1] INFO  c.f.jobs.CacheUpdaterJob - starting cache updator job!
2021-05-20 20:23:23 [AWT-EventQueue-0] INFO  net.runelite.client.ui.ClientUI - Showing frame net.runelite.client.ui.ContainableFrame[frame0,1305,60,1409x453,invalid,layout=java.awt.BorderLayout,title=RuneLite,resizable,maximized,defaultCloseOperation=DO_NOTHING_ON_CLOSE,rootPane=javax.swing.JRootPane[,0,0,2249x1366,invalid,layout=org.pushingpixels.substance.internal.ui.SubstanceRootPaneUI$SubstanceRootLayout,alignmentX=0.0,alignmentY=0.0,border=org.pushingpixels.substance.internal.utils.border.SubstancePaneBorder@18833be6,flags=16777673,maximumSize=,minimumSize=,preferredSize=],rootPaneCheckingEnabled=true]
2021-05-20 20:23:29 [Client] ERROR n.r.client.plugins.gpu.GpuPlugin - Error starting GPU plugin
java.lang.UnsatisfiedLinkError: Can't load library: /home/ashe/natives/linux-amd64/libgluegen_rt.so
	at java.base/java.lang.ClassLoader.loadLibrary(ClassLoader.java:2387)
	at java.base/java.lang.Runtime.load0(Runtime.java:746)
	at java.base/java.lang.System.load(System.java:1857)
	at com.jogamp.common.jvm.JNILibLoaderBase.loadLibraryInternal(JNILibLoaderBase.java:625)
	at com.jogamp.common.jvm.JNILibLoaderBase.access$000(JNILibLoaderBase.java:64)
	at com.jogamp.common.jvm.JNILibLoaderBase$DefaultAction.loadLibrary(JNILibLoaderBase.java:107)
	at com.jogamp.common.jvm.JNILibLoaderBase.loadLibrary(JNILibLoaderBase.java:488)
	at com.jogamp.common.os.DynamicLibraryBundle$GlueJNILibLoader.loadLibrary(DynamicLibraryBundle.java:427)
	at com.jogamp.common.os.Platform$1.run(Platform.java:321)
	at java.base/java.security.AccessController.doPrivileged(AccessController.java:312)
	at com.jogamp.common.os.Platform.<clinit>(Platform.java:290)
	at com.jogamp.opengl.GLProfile.<clinit>(GLProfile.java:154)
	at net.runelite.client.plugins.gpu.GpuPlugin.lambda$startUp$2(GpuPlugin.java:329)
	at net.runelite.client.callback.ClientThread.invoke(ClientThread.java:99)
	at net.runelite.client.callback.Hooks.clientMainLoop(Hooks.java:195)
	at eg.ct(eg.java:35168)
	at client.ak(client.java)
	at aq.xz(aq.java:357)
	at aq.run(aq.java:311)
	at java.base/java.lang.Thread.run(Thread.java:831)
2021-05-20 20:23:29 [Client] WARN  n.r.client.callback.ClientThread - Exception in invoke
java.lang.NoClassDefFoundError: Could not initialize class com.jogamp.opengl.GLProfile
	at net.runelite.client.plugins.gpu.GpuPlugin.lambda$shutDown$4(GpuPlugin.java:495)
	at net.runelite.client.callback.ClientThread.lambda$invoke$0(ClientThread.java:48)
	at net.runelite.client.callback.ClientThread.invoke(ClientThread.java:61)
	at net.runelite.client.callback.ClientThread.invoke(ClientThread.java:46)
	at net.runelite.client.plugins.gpu.GpuPlugin.shutDown(GpuPlugin.java:448)
	at net.runelite.client.plugins.gpu.GpuPlugin.lambda$startUp$2(GpuPlugin.java:439)
	at net.runelite.client.callback.ClientThread.invoke(ClientThread.java:99)
	at net.runelite.client.callback.Hooks.clientMainLoop(Hooks.java:195)
	at eg.ct(eg.java:35168)
	at client.ak(client.java)
	at aq.xz(aq.java:357)
	at aq.run(aq.java:311)
	at java.base/java.lang.Thread.run(Thread.java:831)
2021-05-20 20:23:29 [Client] WARN  n.r.client.callback.ClientThread - Exception in invoke
java.lang.NoClassDefFoundError: Could not initialize class com.jogamp.opengl.GLProfile
	at net.runelite.client.plugins.gpu.GpuPlugin.lambda$shutDown$4(GpuPlugin.java:495)
	at net.runelite.client.callback.ClientThread.lambda$invoke$0(ClientThread.java:48)
	at net.runelite.client.callback.ClientThread.invoke(ClientThread.java:99)
	at net.runelite.client.callback.Hooks.clientMainLoop(Hooks.java:195)
	at eg.ct(eg.java:35168)
	at client.ak(client.java)
	at aq.xz(aq.java:357)
	at aq.run(aq.java:311)
	at java.base/java.lang.Thread.run(Thread.java:831)
2021-05-20 20:23:40 [Client] INFO  c.f.controller.FlippingPlugin - Crystal xo has just logged in!
2021-05-20 20:23:40 [Client] INFO  c.f.controller.FlippingPlugin - data handler does not contain data for Crystal xo
2021-05-20 20:23:40 [Client] INFO  c.f.controller.DataHandler - adding Crystal xo to data handler
2021-05-20 20:23:40 [Client] INFO  c.f.controller.FlippingPlugin - changing view to Crystal xo
2021-05-20 20:23:40 [Client] INFO  c.f.controller.FlippingPlugin - starting slot timers on login
2021-05-20 20:23:45 [Client] ERROR n.r.client.plugins.gpu.GpuPlugin - Error starting GPU plugin
java.lang.NoClassDefFoundError: Could not initialize class com.jogamp.opengl.GLProfile
	at net.runelite.client.plugins.gpu.GpuPlugin.lambda$startUp$2(GpuPlugin.java:329)
	at net.runelite.client.callback.ClientThread.invoke(ClientThread.java:99)
	at net.runelite.client.callback.Hooks.clientMainLoop(Hooks.java:195)
	at eg.ct(eg.java:35168)
	at client.ak(client.java)
	at aq.xz(aq.java:357)
	at aq.run(aq.java:311)
	at java.base/java.lang.Thread.run(Thread.java:831)
2021-05-20 20:23:45 [Client] WARN  n.r.client.callback.ClientThread - Exception in invoke
java.lang.NoClassDefFoundError: Could not initialize class com.jogamp.opengl.GLProfile
	at net.runelite.client.plugins.gpu.GpuPlugin.lambda$shutDown$4(GpuPlugin.java:495)
	at net.runelite.client.callback.ClientThread.lambda$invoke$0(ClientThread.java:48)
	at net.runelite.client.callback.ClientThread.invoke(ClientThread.java:61)
	at net.runelite.client.callback.ClientThread.invoke(ClientThread.java:46)
	at net.runelite.client.plugins.gpu.GpuPlugin.shutDown(GpuPlugin.java:448)
	at net.runelite.client.plugins.gpu.GpuPlugin.lambda$startUp$2(GpuPlugin.java:439)
	at net.runelite.client.callback.ClientThread.invoke(ClientThread.java:99)
	at net.runelite.client.callback.Hooks.clientMainLoop(Hooks.java:195)
	at eg.ct(eg.java:35168)
	at client.ak(client.java)
	at aq.xz(aq.java:357)
	at aq.run(aq.java:311)
	at java.base/java.lang.Thread.run(Thread.java:831)
2021-05-20 20:23:45 [Client] WARN  n.r.client.callback.ClientThread - Exception in invoke
java.lang.NoClassDefFoundError: Could not initialize class com.jogamp.opengl.GLProfile
	at net.runelite.client.plugins.gpu.GpuPlugin.lambda$shutDown$4(GpuPlugin.java:495)
	at net.runelite.client.callback.ClientThread.lambda$invoke$0(ClientThread.java:48)
	at net.runelite.client.callback.ClientThread.invoke(ClientThread.java:99)
	at net.runelite.client.callback.Hooks.clientMainLoop(Hooks.java:195)
	at eg.ct(eg.java:35168)
	at client.ak(client.java)
	at aq.xz(aq.java:357)
	at aq.run(aq.java:311)
	at java.base/java.lang.Thread.run(Thread.java:831)
2021-05-20 20:23:50 [Client] INFO  c.f.controller.FlippingPlugin - Crystal xo is logging out
2021-05-20 20:23:50 [Client] INFO  c.f.controller.DataHandler - storing data
2021-05-20 20:23:50 [Client] INFO  c.f.controller.DataHandler - accounts with unsaved changes are [Crystal xo]. Saving them.
2021-05-20 20:23:50 [Client] INFO  c.f.db.TradePersister - storing trades for Crystal xo
```
**To Reproduce**
Steps to reproduce the behavior:
1. Install runelite package
2. Log in and try to activate runelite plugin
3. It fails - check logs. Could be hardware dependent

**Expected behavior**
The GPU plugin enables without issue.

Instead, it disables instantaneously and outputs this to logs:

**Notify maintainers**
@Kmeakin

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.37, NixOS, 21.05pre289339.83d907fd760 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.11`
 - channels(root): `"nixos-21.05pre289339.83d907fd760"`
 - channels(ashe): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/123827
