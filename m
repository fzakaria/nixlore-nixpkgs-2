From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `gradle` for aarch64-linux will not run on via qemu-user
Date: Mon, 18 Sep 2023 17:50:35 +0000
Message-ID: <255780.c1724093172@nixpkgs.nixlore.dev>
In-Reply-To: <255780@nixpkgs.nixlore.dev>
References: <255780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255780#issuecomment-1724093172
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I attempted to attach a debugger to Gradle, but stepping through `org.gradle.api.internal.classpath.DefaultModuleRegistry.loadModuleProperties` and `loadOptionalModule` in a debugger causes the problem to disappear. Gradle still fails to work, though and eventually fails with another exception:

```
java.lang.NullPointerException: Cannot invoke "java.util.Set.iterator()" because the return value of "org.gradle.api.internal.classpath.DefaultModuleRegistry$DefaultModule.getRequiredModules()" is null
	at org.gradle.api.internal.classpath.DefaultModuleRegistry$DefaultModule.collectRequiredModules(DefaultModuleRegistry.java:431)
	at org.gradle.api.internal.classpath.DefaultModuleRegistry$DefaultModule.collectDependenciesOf(DefaultModuleRegistry.java:443)
	at org.gradle.api.internal.classpath.DefaultModuleRegistry$DefaultModule.collectRequiredModules(DefaultModuleRegistry.java:437)
	at org.gradle.api.internal.classpath.DefaultModuleRegistry$DefaultModule.collectDependenciesOf(DefaultModuleRegistry.java:443)
	at org.gradle.api.internal.classpath.DefaultModuleRegistry$DefaultModule.collectRequiredModules(DefaultModuleRegistry.java:432)
	at org.gradle.api.internal.classpath.DefaultModuleRegistry$DefaultModule.collectDependenciesOf(DefaultModuleRegistry.java:443)
	at org.gradle.api.internal.classpath.DefaultModuleRegistry$DefaultModule.collectRequiredModules(DefaultModuleRegistry.java:432)
	at org.gradle.api.internal.classpath.DefaultModuleRegistry$DefaultModule.getAllRequiredModules(DefaultModuleRegistry.java:414)
	at org.gradle.api.internal.classpath.DefaultModuleRegistry$DefaultModule.getAllRequiredModulesClasspath(DefaultModuleRegistry.java:421)
	at org.gradle.api.internal.DefaultClassPathProvider.findClassPath(DefaultClassPathProvider.java:31)
	at org.gradle.api.internal.DefaultClassPathRegistry.getClassPath(DefaultClassPathRegistry.java:35)
	at org.gradle.launcher.bootstrap.ProcessBootstrap.runNoExit(ProcessBootstrap.java:49)
	at org.gradle.launcher.bootstrap.ProcessBootstrap.run(ProcessBootstrap.java:37)
	at java.base/jdk.internal.reflect.NativeMethodAccessorImpl.invoke0(Native Method)
	at java.base/jdk.internal.reflect.NativeMethodAccessorImpl.invoke(NativeMethodAccessorImpl.java:77)
	at java.base/jdk.internal.reflect.DelegatingMethodAccessorImpl.invoke(DelegatingMethodAccessorImpl.java:43)
	at java.base/java.lang.reflect.Method.invoke(Method.java:568)
	at org.gradle.launcher.GradleMain.main(GradleMain.java:34)
```

This exception, as far as I can tell, is impossible because `getRequiredModules` cannot ever return `null`:
 - [`getRequiredModules`](https://github.com/gradle/gradle/blob/v8.3.0/subprojects/core/src/main/java/org/gradle/api/internal/classpath/DefaultModuleRegistry.java#L393)
 - [always returns a `new Set`](https://github.com/gradle/gradle/blob/v8.3.0/subprojects/core/src/main/java/org/gradle/api/internal/classpath/DefaultModuleRegistry.java#L226).

I’m not sure where to go from here. Do other Java things work fine with qemu-user?

Here’s how I ran Gradle so that it can be remote-debugged:

```shell
nix shell --system aarch64-linux nixpkgs/nixos-unstable#{coreutils,bash,gradle,openjdk17} --command sh -c 'exec env -i HOME=/tmp/h PATH=$PATH bash --noprofile --norc'
bash-5.2$ cat `which gradle` # get path to gradle-launcher-8.3.jar
bash-5.2$ java -agentlib:jdwp=transport=dt_socket,server=y,suspend=y,address=5005 -classpath /nix/store/9iy553chxc2gb8w2c4di7f2yinpa70i1-gradle-8.3/lib/gradle/lib/gradle-launcher-8.3.jar org.gradle.launcher.GradleMain
```
