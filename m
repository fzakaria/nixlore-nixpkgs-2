From: "mainrs" <mainrs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: JetBrains products hang on launch
Date: Mon, 29 Nov 2021 00:44:41 +0000
Message-ID: <147788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147788
X-GitHub-Login: mainrs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Starting any of the following products doesn't show a window. Running it in the terminal prints some exceptions and shows that the program hangs afterwards.

### Additional context
```console
$ idea-ultimate
2021-11-29 01:40:08,183 [    182]   WARN - llij.ide.plugins.PluginManager - id redefinition ([row,col,system-id]: [2,3,"product classpath"]) 
Exception in thread "AWT-EventQueue-0" java.lang.IllegalArgumentException: Width (0) and height (0) cannot be <= 0
        at java.desktop/java.awt.image.DirectColorModel.createCompatibleWritableRaster(DirectColorModel.java:1016)
        at java.desktop/java.awt.GraphicsConfiguration.createCompatibleImage(GraphicsConfiguration.java:186)
        at java.desktop/sun.awt.image.SunVolatileImage.getBackupImage(SunVolatileImage.java:251)
        at java.desktop/sun.awt.image.VolatileSurfaceManager.getBackupSurface(VolatileSurfaceManager.java:279)
        at java.desktop/sun.awt.image.VolatileSurfaceManager.initialize(VolatileSurfaceManager.java:134)
        at java.desktop/sun.awt.image.SunVolatileImage.<init>(SunVolatileImage.java:93)
        at java.desktop/sun.awt.image.SunVolatileImage.<init>(SunVolatileImage.java:122)
        at java.desktop/java.awt.GraphicsConfiguration.createCompatibleVolatileImage(GraphicsConfiguration.java:307)
        at java.desktop/java.awt.GraphicsConfiguration.createCompatibleVolatileImage(GraphicsConfiguration.java:241)
        at java.desktop/sun.java2d.xr.XRPMBlitLoops.cacheToTmpSurface(XRPMBlitLoops.java:138)
        at java.desktop/sun.java2d.xr.XrSwToPMTransformedBlit.Transform(XRPMBlitLoops.java:413)
        at java.desktop/sun.java2d.xr.XRDrawImage.renderImageXform(XRDrawImage.java:66)
        at java.desktop/sun.java2d.pipe.DrawImage.transformImage(DrawImage.java:264)
        at java.desktop/sun.java2d.pipe.DrawImage.scaleImage(DrawImage.java:124)
        at java.desktop/sun.java2d.pipe.DrawImage.scaleImage(DrawImage.java:1063)
        at java.desktop/sun.java2d.pipe.ValidatePipe.scaleImage(ValidatePipe.java:207)
        at java.desktop/sun.java2d.SunGraphics2D.drawImage(SunGraphics2D.java:3387)
        at java.desktop/sun.java2d.SunGraphics2D.drawImage(SunGraphics2D.java:3325)
        at com.intellij.util.ui.StartupUiUtil.drawImage(StartupUiUtil.java:267)
        at com.intellij.util.ui.StartupUiUtil.drawImage(StartupUiUtil.java:158)
        at com.intellij.ui.Splash.paint(Splash.java:155)
        at com.intellij.ui.Splash.initAndShow(Splash.java:102)
        at com.intellij.idea.SplashManager.lambda$scheduleShow$0(SplashManager.java:61)
        at java.desktop/java.awt.event.InvocationEvent.dispatch(InvocationEvent.java:313)
        at java.desktop/java.awt.EventQueue.dispatchEventImpl(EventQueue.java:776)
        at java.desktop/java.awt.EventQueue$4.run(EventQueue.java:727)
        at java.desktop/java.awt.EventQueue$4.run(EventQueue.java:721)
        at java.base/java.security.AccessController.doPrivileged(Native Method)
        at java.base/java.security.ProtectionDomain$JavaSecurityAccessImpl.doIntersectionPrivilege(ProtectionDomain.java:85)
        at java.desktop/java.awt.EventQueue.dispatchEvent(EventQueue.java:746)
        at java.desktop/java.awt.EventDispatchThread.pumpOneEventForFilters(EventDispatchThread.java:203)
        at java.desktop/java.awt.EventDispatchThread.pumpEventsForFilter(EventDispatchThread.java:124)
        at java.desktop/java.awt.EventDispatchThread.pumpEventsForHierarchy(EventDispatchThread.java:113)
        at java.desktop/java.awt.EventDispatchThread.pumpEvents(EventDispatchThread.java:109)
        at java.desktop/java.awt.EventDispatchThread.pumpEvents(EventDispatchThread.java:101)
        at java.desktop/java.awt.EventDispatchThread.run(EventDispatchThread.java:90)
2021-11-29 01:40:11,902 [   3901]   WARN - l.NotificationGroupManagerImpl - Notification group CodeWithMe is already registered (group=com.intellij.notification.NotificationGroup@109f9544). Plugin descriptor: PluginDescriptor(name=Code With Me, id=com.jetbrains.codeWithMe, descriptorPath=plugin.xml, path=/nix/store/9r2nya90bj45fmpnddgzkh8bj8gli1rl-idea-ultimate-2021.2.3/idea-ultimate-2021.2.3/plugins/cwm-plugin, version=212.5457.46, package=null) 
2021-11-29 01:40:12,126 [   4125]  ERROR - pplication.impl.LaterInvocator - null 
java.lang.ExceptionInInitializerError
        at java.base/jdk.internal.reflect.NativeConstructorAccessorImpl.newInstance0(Native Method)
        at java.base/jdk.internal.reflect.NativeConstructorAccessorImpl.newInstance(NativeConstructorAccessorImpl.java:62)
        at java.base/jdk.internal.reflect.DelegatingConstructorAccessorImpl.newInstance(DelegatingConstructorAccessorImpl.java:45)
        at java.base/java.lang.reflect.Constructor.newInstance(Constructor.java:490)
        at com.intellij.serviceContainer.ConstructorInjectionKt.instantiateUsingPicoContainer(constructorInjection.kt:47)
        at com.intellij.serviceContainer.ComponentManagerImpl.instantiateClassWithConstructorInjection(ComponentManagerImpl.kt:877)
        at com.intellij.serviceContainer.ServiceComponentAdapter.createAndInitialize(ServiceComponentAdapter.kt:48)
        at com.intellij.serviceContainer.ServiceComponentAdapter.doCreateInstance(ServiceComponentAdapter.kt:36)
        at com.intellij.serviceContainer.BaseComponentAdapter.getInstanceUncached(BaseComponentAdapter.kt:113)
        at com.intellij.serviceContainer.BaseComponentAdapter.getInstance(BaseComponentAdapter.kt:67)
        at com.intellij.serviceContainer.BaseComponentAdapter.getInstance$default(BaseComponentAdapter.kt:60)
        at com.intellij.serviceContainer.ComponentManagerImpl.doGetService(ComponentManagerImpl.kt:590)
        at com.intellij.serviceContainer.ComponentManagerImpl.getService(ComponentManagerImpl.kt:573)
        at com.intellij.openapi.client.ClientAwareComponentManager.getFromSelfOrCurrentSession(ClientAwareComponentManager.kt:37)
        at com.intellij.openapi.client.ClientAwareComponentManager.getService(ClientAwareComponentManager.kt:22)
        at com.intellij.ide.dnd.DnDManager.getInstance(DnDManager.java:14)
        at com.intellij.ide.dnd.DnDSupport.<init>(DnDSupport.java:53)
        at com.intellij.ide.dnd.DnDSupport$1.install(DnDSupport.java:264)
        at com.intellij.openapi.wm.impl.welcomeScreen.ProjectsTabFactory$1.buildComponent(ProjectsTabFactory.java:97)
        at com.intellij.openapi.wm.impl.welcomeScreen.TabbedWelcomeScreen$DefaultWelcomeScreenTab.getAssociatedComponent(TabbedWelcomeScreen.java:190)
        at com.intellij.openapi.wm.impl.welcomeScreen.TabbedWelcomeScreen$2.create(TabbedWelcomeScreen.java:134)
        at com.intellij.openapi.wm.impl.welcomeScreen.TabbedWelcomeScreen$2.create(TabbedWelcomeScreen.java:126)
        at com.intellij.ui.CardLayoutPanel.createValue(CardLayoutPanel.java:73)
        at com.intellij.ui.CardLayoutPanel.select(CardLayoutPanel.java:101)
        at com.intellij.ui.CardLayoutPanel.select(CardLayoutPanel.java:86)
        at com.intellij.openapi.wm.impl.welcomeScreen.TabbedWelcomeScreen.lambda$new$0(TabbedWelcomeScreen.java:46)
        at java.desktop/javax.swing.JList.fireSelectionValueChanged(JList.java:1804)
        at java.desktop/javax.swing.JList$ListSelectionHandler.valueChanged(JList.java:1818)
        at java.desktop/javax.swing.DefaultListSelectionModel.fireValueChanged(DefaultListSelectionModel.java:219)
        at java.desktop/javax.swing.DefaultListSelectionModel.fireValueChanged(DefaultListSelectionModel.java:199)
        at java.desktop/javax.swing.DefaultListSelectionModel.fireValueChanged(DefaultListSelectionModel.java:246)
        at java.desktop/javax.swing.DefaultListSelectionModel.changeSelection(DefaultListSelectionModel.java:443)
        at java.desktop/javax.swing.DefaultListSelectionModel.changeSelection(DefaultListSelectionModel.java:453)
        at java.desktop/javax.swing.DefaultListSelectionModel.setSelectionInterval(DefaultListSelectionModel.java:497)
        at java.desktop/javax.swing.JList.setSelectedIndex(JList.java:2205)
        at com.intellij.openapi.wm.impl.welcomeScreen.TabbedWelcomeScreen.<init>(TabbedWelcomeScreen.java:77)
        at com.intellij.openapi.wm.impl.welcomeScreen.FlatWelcomeFrame.<init>(FlatWelcomeFrame.java:91)
        at com.intellij.openapi.wm.impl.welcomeScreen.FlatWelcomeFrameProvider.createFrame(FlatWelcomeFrameProvider.java:14)
        at com.intellij.openapi.wm.impl.welcomeScreen.WelcomeFrame.lambda$prepareToShow$1(WelcomeFrame.java:177)
        at com.intellij.openapi.extensions.impl.ExtensionProcessingHelper.computeSafeIfAny(ExtensionProcessingHelper.java:56)
        at com.intellij.openapi.extensions.ExtensionPointName.computeSafeIfAny(ExtensionPointName.java:54)
        at com.intellij.openapi.wm.impl.welcomeScreen.WelcomeFrame.lambda$prepareToShow$2(WelcomeFrame.java:177)
        at com.intellij.idea.IdeStarter$showWelcomeFrame$1.run(IdeStarter.kt:171)
        at com.intellij.openapi.application.TransactionGuardImpl.runWithWritingAllowed(TransactionGuardImpl.java:214)
        at com.intellij.openapi.application.TransactionGuardImpl.access$200(TransactionGuardImpl.java:21)
        at com.intellij.openapi.application.TransactionGuardImpl$2.run(TransactionGuardImpl.java:196)
        at com.intellij.openapi.application.impl.ApplicationImpl.runIntendedWriteActionOnCurrentThread(ApplicationImpl.java:794)
        at com.intellij.openapi.application.impl.ApplicationImpl.lambda$invokeLater$4(ApplicationImpl.java:350)
        at com.intellij.openapi.application.impl.FlushQueue.doRun(FlushQueue.java:84)
        at com.intellij.openapi.application.impl.FlushQueue.runNextEvent(FlushQueue.java:133)
        at com.intellij.openapi.application.impl.FlushQueue.flushNow(FlushQueue.java:46)
        at com.intellij.openapi.application.impl.FlushQueue$FlushNow.run(FlushQueue.java:189)
        at java.desktop/java.awt.event.InvocationEvent.dispatch(InvocationEvent.java:313)
        at java.desktop/java.awt.EventQueue.dispatchEventImpl(EventQueue.java:776)
        at java.desktop/java.awt.EventQueue$4.run(EventQueue.java:727)
        at java.desktop/java.awt.EventQueue$4.run(EventQueue.java:721)
        at java.base/java.security.AccessController.doPrivileged(Native Method)
        at java.base/java.security.ProtectionDomain$JavaSecurityAccessImpl.doIntersectionPrivilege(ProtectionDomain.java:85)
        at java.desktop/java.awt.EventQueue.dispatchEvent(EventQueue.java:746)
        at com.intellij.ide.IdeEventQueue.defaultDispatchEvent(IdeEventQueue.java:885)
        at com.intellij.ide.IdeEventQueue._dispatchEvent(IdeEventQueue.java:754)
        at com.intellij.ide.IdeEventQueue.lambda$dispatchEvent$6(IdeEventQueue.java:441)
        at com.intellij.openapi.progress.impl.CoreProgressManager.computePrioritized(CoreProgressManager.java:825)
        at com.intellij.ide.IdeEventQueue.lambda$dispatchEvent$7(IdeEventQueue.java:440)
        at com.intellij.openapi.application.impl.ApplicationImpl.runIntendedWriteActionOnCurrentThread(ApplicationImpl.java:794)
        at com.intellij.ide.IdeEventQueue.dispatchEvent(IdeEventQueue.java:486)
        at java.desktop/java.awt.EventDispatchThread.pumpOneEventForFilters(EventDispatchThread.java:203)
        at java.desktop/java.awt.EventDispatchThread.pumpEventsForFilter(EventDispatchThread.java:124)
        at java.desktop/java.awt.EventDispatchThread.pumpEventsForHierarchy(EventDispatchThread.java:113)
        at java.desktop/java.awt.EventDispatchThread.pumpEvents(EventDispatchThread.java:109)
        at java.desktop/java.awt.EventDispatchThread.pumpEvents(EventDispatchThread.java:101)
        at java.desktop/java.awt.EventDispatchThread.run(EventDispatchThread.java:90)
Caused by: java.lang.IllegalArgumentException: Width (0) and height (0) cannot be <= 0
        at java.desktop/java.awt.image.DirectColorModel.createCompatibleWritableRaster(DirectColorModel.java:1016)
        at java.desktop/java.awt.image.BufferedImage.<init>(BufferedImage.java:351)
        at com.intellij.util.JBHiDPIScaledImage.<init>(JBHiDPIScaledImage.java:106)
        at com.intellij.util.JBHiDPIScaledImage.<init>(JBHiDPIScaledImage.java:102)
        at com.intellij.util.JBHiDPIScaledImage.<init>(JBHiDPIScaledImage.java:89)
        at com.intellij.util.JBHiDPIScaledImage.<init>(JBHiDPIScaledImage.java:70)
        at com.intellij.util.ui.ImageUtil.createImage(ImageUtil.java:55)
        at com.intellij.util.ui.ImageUtil.createImage(ImageUtil.java:39)
        at com.intellij.ide.dnd.DnDManagerImpl.<clinit>(DnDManagerImpl.java:54)
        ... 72 more
2021-11-29 01:40:12,132 [   4131]  ERROR - pplication.impl.LaterInvocator - IntelliJ IDEA 2021.2.3  Build #IU-212.5457.46 
2021-11-29 01:40:12,132 [   4131]  ERROR - pplication.impl.LaterInvocator - JDK: 11.0.11; VM: OpenJDK 64-Bit Server VM; Vendor: Oracle Corporation 
2021-11-29 01:40:12,132 [   4131]  ERROR - pplication.impl.LaterInvocator - OS: Linux 
2021-11-29 01:40:12,133 [   4132]  ERROR - pplication.impl.LaterInvocator - Last Action: 
```
### Notify maintainers
@edwtjo @mic92

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.81, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.5pre20211007_844dd90`
 - channels(me): `"nixos-21.05.3801.83667ff60a8, nixos-unstable-21.11pre323695.9aeeb7574fb"`
 - channels(root): `"nixos-22.05pre333986.73369f8d086, nixos-unstable-22.05pre333986.73369f8d086"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module: jetbrains.mps jetbrains.clion jetbrains.idea-ultimate jetbrains.idea-community jetbrains.datagrip jetbrains.pycharm-ultimate
```
Packages installed from `unstable-root`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/147788
