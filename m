From: "badmutex" <badmutex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tlaplusToolbox: 1.6.0 -> 1.7.0
Date: Mon, 13 Jul 2020 00:31:15 +0000
Message-ID: <92646.c657300635@nixpkgs.nixlore.dev>
In-Reply-To: <92646@nixpkgs.nixlore.dev>
References: <92646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92646#issuecomment-657300635
X-GitHub-Login: badmutex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting an error when trying to build this. Seems like a GTK issue? (running in gnome3).  I'll try to test another but here's what I'm seeing for now
```
$ git rev-parse HEAD
887f1978f62d2e12759e3dff2d5ede9d73b4dbc4

$ nix-build -A tlaplusToolbox
$ ./result/bin/tla-toolbox
...
An error has occurred. See the log file
/home/badi/.tla-toolbox/.metadata/.log.
```
That log file looks like
```
!SESSION 2020-07-12 19:23:35.448 -----------------------------------------------
eclipse.buildId=1.7.0
java.version=14.0.1
java.vendor=AdoptOpenJDK
BootLoader constants: OS=linux, ARCH=x86_64, WS=gtk, NL=en_US
Command-line arguments:  -os linux -ws gtk -arch x86_64 -data /home/badi/.tla-toolbox

!ENTRY org.lamport.tla.toolbox.product.standalone 1 -1 2020-07-12 19:23:37.197
!MESSAGE TLA+ Toolbox started without arguments.

!ENTRY org.eclipse.osgi 4 0 2020-07-12 19:23:37.234
!MESSAGE Application error
!STACK 1
java.lang.UnsatisfiedLinkError: 'void org.eclipse.swt.internal.gtk.OS._cachejvmptr()'
        at org.eclipse.swt.internal.gtk.OS._cachejvmptr(Native Method)
        at org.eclipse.swt.internal.gtk.OS.cachejvmptr(OS.java:494)
        at org.eclipse.swt.internal.gtk.OS.<clinit>(OS.java:93)
        at org.eclipse.swt.internal.Converter.wcsToMbcs(Converter.java:209)
        at org.eclipse.swt.internal.Converter.wcsToMbcs(Converter.java:155)
        at org.eclipse.swt.widgets.Display.<clinit>(Display.java:161)
        at org.eclipse.ui.internal.Workbench.createDisplay(Workbench.java:735)
        at org.eclipse.ui.PlatformUI.createDisplay(PlatformUI.java:162)
        at org.lamport.tla.toolbox.Application.start(Application.java:139)
        at org.eclipse.equinox.internal.app.EclipseAppHandle.run(EclipseAppHandle.java:203)
        at org.eclipse.core.runtime.internal.adaptor.EclipseAppLauncher.runApplication(EclipseAppLauncher.java:137)
        at org.eclipse.core.runtime.internal.adaptor.EclipseAppLauncher.start(EclipseAppLauncher.java:107)
        at org.eclipse.core.runtime.adaptor.EclipseStarter.run(EclipseStarter.java:400)
        at org.eclipse.core.runtime.adaptor.EclipseStarter.run(EclipseStarter.java:255)
        at java.base/jdk.internal.reflect.NativeMethodAccessorImpl.invoke0(Native Method)
        at java.base/jdk.internal.reflect.NativeMethodAccessorImpl.invoke(Unknown Source)
        at java.base/jdk.internal.reflect.DelegatingMethodAccessorImpl.invoke(Unknown Source)
        at java.base/java.lang.reflect.Method.invoke(Unknown Source)
        at org.eclipse.equinox.launcher.Main.invokeFramework(Main.java:660)
        at org.eclipse.equinox.launcher.Main.basicRun(Main.java:597)
        at org.eclipse.equinox.launcher.Main.run(Main.java:1468)
        at org.eclipse.equinox.launcher.Main.main(Main.java:1441)

!ENTRY org.eclipse.equinox.http.jetty 4 0 2020-07-12 19:23:37.369
!MESSAGE FrameworkEvent ERROR
!STACK 0
org.osgi.framework.BundleException: Exception in org.eclipse.equinox.http.jetty.internal.Activator.stop() of bundle org.eclipse.equinox.http.jetty.

<SNIP>

Root exception:
java.lang.InterruptedException

<SNIP>
```
