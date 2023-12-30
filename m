From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/tachidesk-server: init at 0.7.0
Date: Sat, 30 Dec 2023 22:49:40 +0000
Message-ID: <257733.c1872620774@nixpkgs.nixlore.dev>
In-Reply-To: <257733@nixpkgs.nixlore.dev>
References: <257733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257733#issuecomment-1872620774
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> /result/bin/tachidesk-server

Yup, that's exactly what I ran.

Here's the full log
```console
> nix-build -A tachidesk-server
> ./result/bin/tachidesk-server

23:46:41.600 [main] INFO  suwayomi.tachidesk.server.ServerSetup - Running Tachidesk v0.7.0 revision r1197
23:46:41.799 [main] INFO  suwayomi.tachidesk.server.util.AppMutex - Mutex status is clear, Resuming startup.
23:46:42.018 [main] INFO  suwayomi.tachidesk.server.database.DBManager - Using h2 database version 1.4
23:46:42.153 [main] INFO  de.neonew.exposed.migrations.RunMigrations - Running migrations on database jdbc:h2:/home/mrcjk/.local/share/Tachidesk/database
23:46:42.423 [main] INFO  de.neonew.exposed.migrations.RunMigrations - Database version before migrations: 25
23:46:42.424 [main] INFO  de.neonew.exposed.migrations.RunMigrations - Migrations finished successfully
java.lang.ExceptionInInitializerError
        at dorkbox.jna.linux.GtkEventDispatch.startGui(GtkEventDispatch.java:80)
        at dorkbox.systemTray.SystemTray.get(SystemTray.java:651)
        at suwayomi.tachidesk.server.util.SystemTray.systemTray(SystemTray.kt:31)
        at suwayomi.tachidesk.server.ServerSetupKt$systemTrayInstance$2.invoke(ServerSetup.kt:54)
        at suwayomi.tachidesk.server.ServerSetupKt$systemTrayInstance$2.invoke(ServerSetup.kt:54)
        at kotlin.SynchronizedLazyImpl.getValue(LazyJVM.kt:74)
        at suwayomi.tachidesk.server.ServerSetupKt.getSystemTrayInstance(ServerSetup.kt:54)
        at suwayomi.tachidesk.server.ServerSetupKt.applicationSetup(ServerSetup.kt:145)
        at suwayomi.tachidesk.MainKt.main(Main.kt:14)
        at suwayomi.tachidesk.MainKt.main(Main.kt)
Caused by: java.lang.RuntimeException: We apologize for this, but we are unable to determine the GTK library is in use, or even if it is in use... Please create an issue for this and include your OS type and configuration.
        at dorkbox.jna.linux.GtkLoader.<clinit>(GtkLoader.java:260)
        ... 10 more
23:46:42.696 [main] INFO  suwayomi.tachidesk.server.util.WebInterfaceManager - WebUI Static files exists and is the correct revision
23:46:42.697 [main] INFO  suwayomi.tachidesk.server.util.WebInterfaceManager - Verifying WebUI Static files...
23:46:42.721 [main] INFO  suwayomi.tachidesk.server.util.WebInterfaceManager - md5: 1af53126be02cba56e539444603b1a09
23:46:42.721 [main] INFO  suwayomi.tachidesk.server.JavalinSetup - Serving web static files for WebUI
23:46:42.744 [main] WARN  io.javalin.Javalin - JDK15 and Kotlin 1.5 break reflection in different ways - the OpenAPI plugin will not work properly. Please visit https://github.com/tipsy/javalin/issues/1193 if you want to help fix this issue.
23:46:42.744 [main] WARN  io.javalin.Javalin - You can disable this warning by doing `OpenApiVersionUtil.logWarnings = false`
23:46:42.753 [main] INFO  io.javalin.Javalin -
       __                      __ _            __ __
      / /____ _ _   __ ____ _ / /(_)____      / // /
 __  / // __ `/| | / // __ `// // // __ \    / // /_
/ /_/ // /_/ / | |/ // /_/ // // // / / /   /__  __/
\____/ \__,_/  |___/ \__,_//_//_//_/ /_/      /_/

          https://javalin.io/documentation

23:46:42.753 [main] INFO  io.javalin.Javalin - Starting Javalin ...
23:46:42.760 [main] INFO  io.javalin.Javalin - You are running Javalin 4.6.6 (released October 2, 2022. Your Javalin version is 454 days old. Consider checking for a newer version.).
23:46:42.823 [main] INFO  io.javalin.Javalin - Static file handler added: StaticFileConfig(hostedPath=/, directory=/home/mrcjk/.local/share/Tachidesk/webUI, location=EXTERNAL, precompress=false, aliasCheck=null, headers={Cache-Control=max-age=0}). File system location: '/home/mrcjk/.local/share/Tachidesk/webUI'
23:46:42.823 [main] INFO  io.javalin.Javalin - Static file handler added: StaticFileConfig(hostedPath=/, directory=META-INF/resources/webjars, location=CLASSPATH, precompress=false, aliasCheck=null, headers={Cache-Control=max-age=31622400}). File system location: 'jar:file:/nix/store/n1y01rrhx2s3jdnk8x2c806rsw1jsprl-Tachidesk-Server-v0.7.0-r1197.jar!/META-INF/resources/webjars'
23:46:42.823 [main] INFO  io.javalin.Javalin - Listening on http://0.0.0.0:4567/
23:46:42.823 [main] INFO  io.javalin.Javalin - Javalin started in 70ms \o/
java.lang.UnsatisfiedLinkError: Can't load library: /nix/store/y33fifmr59gzsswsvradpkskzz62xczx-openjdk-headless-17.0.7+7/lib/openjdk/lib/libawt_xawt.so
        at java.base/java.lang.ClassLoader.loadLibrary(ClassLoader.java:2393)
        at java.base/java.lang.Runtime.load0(Runtime.java:755)
        at java.base/java.lang.System.load(System.java:1953)
        at java.base/jdk.internal.loader.NativeLibraries.load(Native Method)
        at java.base/jdk.internal.loader.NativeLibraries$NativeLibraryImpl.open(NativeLibraries.java:388)
        at java.base/jdk.internal.loader.NativeLibraries.loadLibrary(NativeLibraries.java:232)
        at java.base/jdk.internal.loader.NativeLibraries.loadLibrary(NativeLibraries.java:174)
        at java.base/jdk.internal.loader.NativeLibraries.findFromPaths(NativeLibraries.java:315)
        at java.base/jdk.internal.loader.NativeLibraries.loadLibrary(NativeLibraries.java:285)
        at java.base/java.lang.ClassLoader.loadLibrary(ClassLoader.java:2398)
        at java.base/java.lang.Runtime.loadLibrary0(Runtime.java:818)
        at java.base/java.lang.System.loadLibrary(System.java:1989)
        at java.desktop/java.awt.Toolkit$2.run(Toolkit.java:1388)
        at java.desktop/java.awt.Toolkit$2.run(Toolkit.java:1386)
        at java.base/java.security.AccessController.doPrivileged(AccessController.java:318)
        at java.desktop/java.awt.Toolkit.loadLibraries(Toolkit.java:1385)
        at java.desktop/java.awt.Toolkit.initStatic(Toolkit.java:1423)
        at java.desktop/java.awt.Toolkit.<clinit>(Toolkit.java:1397)
        at java.desktop/java.awt.Desktop.isDesktopSupported(Desktop.java:329)
        at dorkbox.desktop.Desktop.awtSupported(Desktop.java:297)
        at dorkbox.desktop.Desktop.browseURL(Desktop.java:146)
        at dorkbox.desktop.Desktop.browseURL(Desktop.java:122)
        at suwayomi.tachidesk.server.util.Browser.openInBrowser(Browser.kt:30)
        at suwayomi.tachidesk.server.JavalinSetup.javalinSetup$lambda$3$lambda$2(JavalinSetup.kt:75)
        at io.javalin.core.event.EventManager.fireEvent(EventManager.kt:18)
        at io.javalin.Javalin.start(Javalin.java:176)
        at io.javalin.Javalin.start(Javalin.java:148)
        at io.javalin.Javalin.start(Javalin.java:134)
        at suwayomi.tachidesk.server.JavalinSetup.javalinSetup(JavalinSetup.kt:78)
        at suwayomi.tachidesk.MainKt.main(Main.kt:15)
        at suwayomi.tachidesk.MainKt.main(Main.kt)
^[^C23:46:48.317 [Thread-14] INFO  io.javalin.Javalin - Stopping Javalin ...
23:46:48.322 [Thread-14] INFO  io.javalin.Javalin - Javalin has stopped

```
