From: "NetaliDev" <NetaliDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SFTP deployment is boken in JetBrains IDEs on unstable (since 2022.2 versions)
Date: Thu, 01 Sep 2022 18:23:40 +0000
Message-ID: <189298.c1234632342@nixpkgs.nixlore.dev>
In-Reply-To: <189298@nixpkgs.nixlore.dev>
References: <189298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189298#issuecomment-1234632342
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is the interesting part:
```
2022-09-01 17:39:25,307 [  38972]   INFO - c.j.p.w.c.RemoteConnectionManager$3 - Using "/tmp/vfs_cache" as temporary files store.
2022-09-01 17:39:25,336 [  39001]   FINE - #c.j.p.w.c.RemoteConnection - Opening connection to sftp://[censored]/ in @526e4fc7
2022-09-01 17:39:25,358 [  39023]   WARN - #c.j.p.w.c.RemoteConnection - java/lang/constant/Constable
java.lang.NoClassDefFoundError: java/lang/constant/Constable
	at com.intellij.ssh.config.ProductionSshConnectionConfigDelegate.a(SshConnectionConfigService.kt:251)
	at com.intellij.ssh.config.ProductionSshConnectionConfigDelegate.get(SshConnectionConfigService.kt:219)
	at com.intellij.ssh.config.SshConnectionConfigService.get(SshConnectionConfigService.kt:50)
	at com.intellij.ssh.ConnectionBuilder.buildConnectionConfig(ssh.kt:152)
	at com.intellij.ssh.ConnectionBuilder.buildSessionConfig(ssh.kt:159)
	at com.jetbrains.plugins.webDeployment.connections.platform.PlatformSftpFileProvider.doCreateFileSystem(PlatformSftpFileProvider.java:77)
	at org.apache.commons.vfs2.provider.AbstractOriginatingFileProvider.tryToCreateFileSystem(AbstractOriginatingFileProvider.java:142)
	at org.apache.commons.vfs2.provider.AbstractOriginatingFileProvider.getFileSystem(AbstractOriginatingFileProvider.java:89)
	at org.apache.commons.vfs2.provider.AbstractOriginatingFileProvider.findFile(AbstractOriginatingFileProvider.java:69)
	at org.apache.commons.vfs2.provider.AbstractOriginatingFileProvider.findFile(AbstractOriginatingFileProvider.java:54)
	at org.apache.commons.vfs2.impl.DefaultFileSystemManager.resolveFile(DefaultFileSystemManager.java:649)
	at org.apache.commons.vfs2.impl.DefaultFileSystemManager.resolveFile(DefaultFileSystemManager.java:592)
	at com.jetbrains.plugins.webDeployment.connections.RemoteConnectionPool.lambda$createConnection$0(RemoteConnectionPool.java:252)
	at com.intellij.openapi.application.impl.ApplicationImpl$1.run(ApplicationImpl.java:297)
	at java.base/java.util.concurrent.Executors$RunnableAdapter.call(Executors.java:515)
	at java.base/java.util.concurrent.FutureTask.run(FutureTask.java:264)
	at java.base/java.util.concurrent.ThreadPoolExecutor.runWorker(ThreadPoolExecutor.java:1128)
	at java.base/java.util.concurrent.ThreadPoolExecutor$Worker.run(ThreadPoolExecutor.java:628)
	at java.base/java.util.concurrent.Executors$PrivilegedThreadFactory$1$1.run(Executors.java:668)
	at java.base/java.util.concurrent.Executors$PrivilegedThreadFactory$1$1.run(Executors.java:665)
	at java.base/java.security.AccessController.doPrivileged(Native Method)
	at java.base/java.util.concurrent.Executors$PrivilegedThreadFactory$1.run(Executors.java:665)
	at java.base/java.lang.Thread.run(Thread.java:829)
Caused by: java.lang.ClassNotFoundException: java.lang.constant.Constable
	at com.intellij.util.lang.UrlClassLoader.findClass(UrlClassLoader.java:209)
	at java.base/java.lang.ClassLoader.loadClass(ClassLoader.java:589)
	at java.base/java.lang.ClassLoader.loadClass(ClassLoader.java:522)
	... 23 more
2022-09-01 17:39:25,361 [  39026]   WARN - #c.j.p.w.u.WebServerConfigForm - Connection failed
com.jetbrains.plugins.webDeployment.CustomFileSystemException: Connection failed
	at com.jetbrains.plugins.webDeployment.connections.RemoteConnectionPool.lambda$createConnection$0(RemoteConnectionPool.java:271)
	at com.intellij.openapi.application.impl.ApplicationImpl$1.run(ApplicationImpl.java:297)
	at java.base/java.util.concurrent.Executors$RunnableAdapter.call(Executors.java:515)
	at java.base/java.util.concurrent.FutureTask.run(FutureTask.java:264)
	at java.base/java.util.concurrent.ThreadPoolExecutor.runWorker(ThreadPoolExecutor.java:1128)
	at java.base/java.util.concurrent.ThreadPoolExecutor$Worker.run(ThreadPoolExecutor.java:628)
	at java.base/java.util.concurrent.Executors$PrivilegedThreadFactory$1$1.run(Executors.java:668)
	at java.base/java.util.concurrent.Executors$PrivilegedThreadFactory$1$1.run(Executors.java:665)
	at java.base/java.security.AccessController.doPrivileged(Native Method)
	at java.base/java.util.concurrent.Executors$PrivilegedThreadFactory$1.run(Executors.java:665)
	at java.base/java.lang.Thread.run(Thread.java:829)
Caused by: java.lang.NoClassDefFoundError: java/lang/constant/Constable
	at com.intellij.ssh.config.ProductionSshConnectionConfigDelegate.a(SshConnectionConfigService.kt:251)
	at com.intellij.ssh.config.ProductionSshConnectionConfigDelegate.get(SshConnectionConfigService.kt:219)
	at com.intellij.ssh.config.SshConnectionConfigService.get(SshConnectionConfigService.kt:50)
	at com.intellij.ssh.ConnectionBuilder.buildConnectionConfig(ssh.kt:152)
	at com.intellij.ssh.ConnectionBuilder.buildSessionConfig(ssh.kt:159)
	at com.jetbrains.plugins.webDeployment.connections.platform.PlatformSftpFileProvider.doCreateFileSystem(PlatformSftpFileProvider.java:77)
	at org.apache.commons.vfs2.provider.AbstractOriginatingFileProvider.tryToCreateFileSystem(AbstractOriginatingFileProvider.java:142)
	at org.apache.commons.vfs2.provider.AbstractOriginatingFileProvider.getFileSystem(AbstractOriginatingFileProvider.java:89)
	at org.apache.commons.vfs2.provider.AbstractOriginatingFileProvider.findFile(AbstractOriginatingFileProvider.java:69)
	at org.apache.commons.vfs2.provider.AbstractOriginatingFileProvider.findFile(AbstractOriginatingFileProvider.java:54)
	at org.apache.commons.vfs2.impl.DefaultFileSystemManager.resolveFile(DefaultFileSystemManager.java:649)
	at org.apache.commons.vfs2.impl.DefaultFileSystemManager.resolveFile(DefaultFileSystemManager.java:592)
	at com.jetbrains.plugins.webDeployment.connections.RemoteConnectionPool.lambda$createConnection$0(RemoteConnectionPool.java:252)
	... 10 more
Caused by: java.lang.ClassNotFoundException: java.lang.constant.Constable
	at com.intellij.util.lang.UrlClassLoader.findClass(UrlClassLoader.java:209)
	at java.base/java.lang.ClassLoader.loadClass(ClassLoader.java:589)
	at java.base/java.lang.ClassLoader.loadClass(ClassLoader.java:522)
	... 23 more
2022-09-01 17:39:25,613 [  39278]   INFO - #c.i.d.d.s.DbSrcModificationSession$CountedThreadExecutor - DbSrcWriter stopped
2022-09-01 17:39:32,265 [  45930] SEVERE - #c.i.o.a.i.ApplicationImpl - java/lang/constant/Constable
java.lang.NoClassDefFoundError: java/lang/constant/Constable
	at com.intellij.ssh.config.ProductionSshConnectionConfigDelegate.a(SshConnectionConfigService.kt:251)
	at com.intellij.ssh.config.ProductionSshConnectionConfigDelegate.get(SshConnectionConfigService.kt:219)
	at com.intellij.ssh.config.SshConnectionConfigService.get(SshConnectionConfigService.kt:50)
	at com.intellij.ssh.ConnectionBuilder.buildConnectionConfig(ssh.kt:152)
	at com.intellij.ssh.ConnectionBuilder.buildSessionConfig(ssh.kt:159)
	at com.intellij.ssh.ConnectionBuilder.checkCanAuthenticate(ssh.kt:107)
	at com.intellij.ssh.ui.unified.SshCredentialsEditorEx$1.a(SshCredentialsEditorEx.java:72)
	at com.intellij.openapi.application.impl.ApplicationImpl$1.run(ApplicationImpl.java:297)
	at java.base/java.util.concurrent.Executors$RunnableAdapter.call(Executors.java:515)
	at java.base/java.util.concurrent.FutureTask.run(FutureTask.java:264)
	at java.base/java.util.concurrent.ThreadPoolExecutor.runWorker(ThreadPoolExecutor.java:1128)
	at java.base/java.util.concurrent.ThreadPoolExecutor$Worker.run(ThreadPoolExecutor.java:628)
	at java.base/java.util.concurrent.Executors$PrivilegedThreadFactory$1$1.run(Executors.java:668)
	at java.base/java.util.concurrent.Executors$PrivilegedThreadFactory$1$1.run(Executors.java:665)
	at java.base/java.security.AccessController.doPrivileged(Native Method)
	at java.base/java.util.concurrent.Executors$PrivilegedThreadFactory$1.run(Executors.java:665)
	at java.base/java.lang.Thread.run(Thread.java:829)
Caused by: java.lang.ClassNotFoundException: java.lang.constant.Constable
	at com.intellij.util.lang.UrlClassLoader.findClass(UrlClassLoader.java:209)
	at java.base/java.lang.ClassLoader.loadClass(ClassLoader.java:589)
	at java.base/java.lang.ClassLoader.loadClass(ClassLoader.java:522)
	... 17 more
2022-09-01 17:39:32,269 [  45934] SEVERE - #c.i.o.a.i.ApplicationImpl - PhpStorm 2022.2.1  Build #PS-222.3739.61
2022-09-01 17:39:32,269 [  45934] SEVERE - #c.i.o.a.i.ApplicationImpl - JDK: 11.0.13; VM: OpenJDK 64-Bit Server VM; Vendor: Oracle Corporation
2022-09-01 17:39:32,269 [  45934] SEVERE - #c.i.o.a.i.ApplicationImpl - OS: Linux
```
