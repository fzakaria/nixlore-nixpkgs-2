From: "ca5ua1" <ca5ua1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: android-studio cannot launch the Android emulator
Date: Sun, 14 Jan 2024 07:31:43 +0000
Message-ID: <167343.c1890871896@nixpkgs.nixlore.dev>
In-Reply-To: <167343@nixpkgs.nixlore.dev>
References: <167343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167343#issuecomment-1890871896
X-GitHub-Login: ca5ua1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, still doesn't work. Either unstable - https://github.com/NixOS/nixpkgs/issues/267176
Since Genymotion doesn't work - seems there is no _easy_ way to emulate android on NixOS.
Here is more recent log from stable (starting device via device manager):
```

[nix-shell:~]$ android-studio
CompileCommand: exclude com/intellij/openapi/vfs/impl/FilePartNodeRoot.trieDescend bool exclude = true
2024-01-14 10:13:14,696 [   1141] SEVERE - #c.i.i.ApplicationLoader - null
java.lang.NullPointerException
        at java.base/java.util.Objects.requireNonNull(Objects.java:208)
        at java.base/sun.nio.fs.UnixFileSystem.getPath(UnixFileSystem.java:263)
        at java.base/java.nio.file.Path.of(Path.java:147)
        at java.base/java.nio.file.Paths.get(Paths.java:69)
        at java.base/jdk.internal.platform.CgroupUtil.lambda$readStringValue$1(CgroupUtil.java:67)
        at java.base/java.security.AccessController.doPrivileged(AccessController.java:569)
        at java.base/jdk.internal.platform.CgroupUtil.readStringValue(CgroupUtil.java:69)
        at java.base/jdk.internal.platform.CgroupSubsystemController.getStringValue(CgroupSubsystemController.java:65)
        at java.base/jdk.internal.platform.CgroupSubsystemController.getLongValue(CgroupSubsystemController.java:124)
        at java.base/jdk.internal.platform.cgroupv1.CgroupV1Subsystem.getLongValue(CgroupV1Subsystem.java:190)
        at java.base/jdk.internal.platform.cgroupv1.CgroupV1Subsystem.getHierarchical(CgroupV1Subsystem.java:160)
        at java.base/jdk.internal.platform.cgroupv1.CgroupV1Subsystem.initSubSystem(CgroupV1Subsystem.java:85)
        at java.base/jdk.internal.platform.cgroupv1.CgroupV1Subsystem.getInstance(CgroupV1Subsystem.java:61)
        at java.base/jdk.internal.platform.CgroupSubsystemFactory.create(CgroupSubsystemFactory.java:121)
        at java.base/jdk.internal.platform.CgroupSubsystemFactory.create(CgroupSubsystemFactory.java:91)
        at java.base/jdk.internal.platform.CgroupMetrics.getInstance(CgroupMetrics.java:183)
        at java.base/jdk.internal.platform.SystemMetrics.instance(SystemMetrics.java:29)
        at java.base/jdk.internal.platform.Metrics.systemMetrics(Metrics.java:58)
        at java.base/jdk.internal.platform.Container.metrics(Container.java:43)
        at jdk.management/com.sun.management.internal.OperatingSystemImpl.<init>(OperatingSystemImpl.java:183)
        at jdk.management/com.sun.management.internal.PlatformMBeanProviderImpl.getOperatingSystemMXBean(PlatformMBeanProviderImpl.java:280)
        at jdk.management/com.sun.management.internal.PlatformMBeanProviderImpl$3.nameToMBeanMap(PlatformMBeanProviderImpl.java:199)
        at java.management/sun.management.spi.PlatformMBeanProvider$PlatformComponent.getMBeans(PlatformMBeanProvider.java:195)
        at java.management/java.lang.management.ManagementFactory.getPlatformMXBean(ManagementFactory.java:687)
        at java.management/java.lang.management.ManagementFactory.getOperatingSystemMXBean(ManagementFactory.java:389)
        at com.android.tools.analytics.HostData$osBean$2.invoke(HostData.kt:31)
        at com.android.tools.analytics.HostData$osBean$2.invoke(HostData.kt:30)
        at com.android.tools.analytics.StubbableLazy.getValue(HostData.kt:83)
        at com.android.tools.analytics.StubbableLazy.getValue(HostData.kt:89)
        at com.android.tools.analytics.HostData.getOsBean(HostData.kt:30)
        at com.android.tools.idea.stats.AndroidStudioUsageTracker.getMachineDetails(AndroidStudioUsageTracker.kt:152)
        at com.android.tools.idea.stats.AndroidStudioUsageTracker.studioPing(AndroidStudioUsageTracker.kt:233)
        at com.android.tools.idea.stats.AndroidStudioUsageTracker.setup(AndroidStudioUsageTracker.kt:175)
        at com.android.tools.idea.startup.AndroidStudioInitializer.setupAnalytics(AndroidStudioInitializer.java:60)
        at com.android.tools.idea.startup.AndroidStudioInitializer.componentsInitialized(AndroidStudioInitializer.java:40)
        at com.intellij.idea.ApplicationLoader$callAppInitialized$1$1.run(ApplicationLoader.kt:485)
        at java.base/java.util.concurrent.ForkJoinTask$AdaptedRunnableAction.exec(ForkJoinTask.java:1375)
        at java.base/java.util.concurrent.ForkJoinTask.doExec(ForkJoinTask.java:373)
        at java.base/java.util.concurrent.ForkJoinPool$WorkQueue.topLevelExec(ForkJoinPool.java:1182)
        at java.base/java.util.concurrent.ForkJoinPool.scan(ForkJoinPool.java:1655)
        at java.base/java.util.concurrent.ForkJoinPool.runWorker(ForkJoinPool.java:1622)
        at java.base/java.util.concurrent.ForkJoinWorkerThread.run(ForkJoinWorkerThread.java:165)
2024-01-14 10:13:14,704 [   1149] SEVERE - #c.i.i.ApplicationLoader - Android Studio Flamingo | 2022.2.1 Patch 1  Build #AI-222.4459.24.2221.9971841
2024-01-14 10:13:14,705 [   1150] SEVERE - #c.i.i.ApplicationLoader - JDK: 17.0.6; VM: OpenJDK 64-Bit Server VM; Vendor: JetBrains s.r.o.
2024-01-14 10:13:14,705 [   1150] SEVERE - #c.i.i.ApplicationLoader - OS: Linux
2024-01-14 10:13:33,396 [  19841]   WARN - #c.a.t.i.a.HaxmAlert - Check for emulation acceleration failed
java.lang.NullPointerException
        at java.base/java.util.Objects.requireNonNull(Objects.java:208)
        at java.base/sun.nio.fs.UnixFileSystem.getPath(UnixFileSystem.java:263)
        at java.base/java.nio.file.Path.of(Path.java:147)
        at java.base/java.nio.file.Paths.get(Paths.java:69)
        at java.base/jdk.internal.platform.CgroupUtil.lambda$readStringValue$1(CgroupUtil.java:67)
        at java.base/java.security.AccessController.doPrivileged(AccessController.java:569)
        at java.base/jdk.internal.platform.CgroupUtil.readStringValue(CgroupUtil.java:69)
        at java.base/jdk.internal.platform.CgroupSubsystemController.getStringValue(CgroupSubsystemController.java:65)
        at java.base/jdk.internal.platform.CgroupSubsystemController.getLongValue(CgroupSubsystemController.java:124)
        at java.base/jdk.internal.platform.cgroupv1.CgroupV1Subsystem.getLongValue(CgroupV1Subsystem.java:190)
        at java.base/jdk.internal.platform.cgroupv1.CgroupV1Subsystem.getHierarchical(CgroupV1Subsystem.java:160)
        at java.base/jdk.internal.platform.cgroupv1.CgroupV1Subsystem.initSubSystem(CgroupV1Subsystem.java:85)
        at java.base/jdk.internal.platform.cgroupv1.CgroupV1Subsystem.getInstance(CgroupV1Subsystem.java:61)
        at java.base/jdk.internal.platform.CgroupSubsystemFactory.create(CgroupSubsystemFactory.java:121)
        at java.base/jdk.internal.platform.CgroupSubsystemFactory.create(CgroupSubsystemFactory.java:91)
        at java.base/jdk.internal.platform.CgroupMetrics.getInstance(CgroupMetrics.java:183)
        at java.base/jdk.internal.platform.SystemMetrics.instance(SystemMetrics.java:29)
        at java.base/jdk.internal.platform.Metrics.systemMetrics(Metrics.java:58)
        at java.base/jdk.internal.platform.Container.metrics(Container.java:43)
        at jdk.management/com.sun.management.internal.OperatingSystemImpl.<init>(OperatingSystemImpl.java:183)
        at jdk.management/com.sun.management.internal.PlatformMBeanProviderImpl.getOperatingSystemMXBean(PlatformMBeanProviderImpl.java:280)
        at jdk.management/com.sun.management.internal.PlatformMBeanProviderImpl$3.nameToMBeanMap(PlatformMBeanProviderImpl.java:199)
        at java.management/sun.management.spi.PlatformMBeanProvider$PlatformComponent.getMBeans(PlatformMBeanProvider.java:195)
        at java.management/java.lang.management.ManagementFactory.getPlatformMXBean(ManagementFactory.java:687)
        at java.management/java.lang.management.ManagementFactory.getOperatingSystemMXBean(ManagementFactory.java:389)
        at com.android.tools.idea.avdmanager.AvdManagerConnection.checkMemorySize(AvdManagerConnection.java:1185)
        at com.android.tools.idea.avdmanager.AvdManagerConnection.getMemorySize(AvdManagerConnection.java:1179)
        at com.android.tools.idea.avdmanager.AvdManagerConnection.checkAcceleration(AvdManagerConnection.java:865)
        at com.google.common.util.concurrent.TrustedListenableFutureTask$TrustedFutureInterruptibleTask.runInterruptibly(TrustedListenableFutureTask.java:131)
        at com.google.common.util.concurrent.InterruptibleTask.run(InterruptibleTask.java:74)
        at com.google.common.util.concurrent.TrustedListenableFutureTask.run(TrustedListenableFutureTask.java:82)
        at java.base/java.util.concurrent.ThreadPoolExecutor.runWorker(ThreadPoolExecutor.java:1136)
        at java.base/java.util.concurrent.ThreadPoolExecutor$Worker.run(ThreadPoolExecutor.java:635)
        at java.base/java.util.concurrent.Executors$PrivilegedThreadFactory$1$1.run(Executors.java:702)
        at java.base/java.util.concurrent.Executors$PrivilegedThreadFactory$1$1.run(Executors.java:699)
        at java.base/java.security.AccessController.doPrivileged(AccessController.java:399)
        at java.base/java.util.concurrent.Executors$PrivilegedThreadFactory$1.run(Executors.java:699)
        at java.base/java.lang.Thread.run(Thread.java:833)
2024-01-14 10:17:56,755 [ 283200]   WARN - #c.a.s.i.a.AvdManager - Failed 'chattr' for /home/casual/.android/avd/Pixel_6_API_34.avd:
2024-01-14 10:17:56,755 [ 283200]   WARN - #c.a.s.i.a.AvdManager -  -- chattr: /usr/lib/libc.so.6: version `GLIBC_2.38' not found (required by chattr)
2024-01-14 10:17:57,023 [ 283468]   WARN - #c.a.t.i.a.AvdManagerConnection - Unable to determine if Pixel_6_API_34 is online, assuming it's not
2024-01-14 10:17:58,942 [ 285387]   WARN - #c.a.t.i.a.AvdManagerConnection - Unable to determine if Pixel_6_API_34 is online, assuming it's not
2024-01-14 10:18:23,061 [ 309506]   WARN - #c.a.t.i.a.AvdManagerConnection - Unable to determine if Pixel_6_API_34 is online, assuming it's not
2024-01-14 10:19:11,217 [ 357662]   WARN - #c.a.s.i.a.AvdManager - Failed 'chattr' for /home/casual/.android/avd/Pixel_6_API_34_2.avd:
2024-01-14 10:19:11,217 [ 357662]   WARN - #c.a.s.i.a.AvdManager -  -- chattr: /usr/lib/libc.so.6: version `GLIBC_2.38' not found (required by chattr)
2024-01-14 10:19:11,474 [ 357919]   WARN - #c.a.t.i.a.AvdManagerConnection - Unable to determine if Pixel_6_API_34_2 is online, assuming it's not
2024-01-14 10:19:14,325 [ 360770]   WARN - #c.a.t.i.a.AvdManagerConnection - Unable to determine if Pixel_6_API_34_2 is online, assuming it's not
2024-01-14 10:19:14,325 [ 360770]   WARN - #c.a.t.i.a.AvdManagerConnection - Unable to determine if Pixel_6_API_34 is online, assuming it's not

```
