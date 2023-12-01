From: "alex-fu27" <alex-fu27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wraith-master: init at 1.2.1
Date: Fri, 01 Dec 2023 10:27:33 +0000
Message-ID: <169361.c1835845266@nixpkgs.nixlore.dev>
In-Reply-To: <169361@nixpkgs.nixlore.dev>
References: <169361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169361#issuecomment-1835845266
X-GitHub-Login: alex-fu27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why is this still a draft? Is it still relevant? In case you want to still get it into nixpkgs, it currently doesnt build:
```
building '/nix/store/gnq9ssrj06sspzk8yaljiwc8hq5dxgqb-wraith-master-1.2.1.drv'...
unpacking sources
unpacking source archive /nix/store/ld05v6mgc2xkaavj7n4xa0rbj1hvh742-source
source root is source
patching sources
updateAutotoolsGnuConfigScriptsPhase
configuring
no configure script, doing nothing
building
build flags: SHELL=/nix/store/q1c2flcykgr4wwg5a6h450hxbk4ch589-bash-5.2-p15/bin/bash
install -Dm 0644 resources/common/99-wraith-master.rules build/PACKAGE/udev/99-wraith-master.rules
mkdir -p build/PACKAGE/man
scdoc < resources/cli/wraith-master.1.scd > build/PACKAGE/man/wraith-master.1
scdoc < resources/gtk/wraith-master-gtk.1.scd > build/PACKAGE/man/wraith-master-gtk.1
gradle --no-daemon --console=plain  linkReleaseExecutableLinuxX64

Welcome to Gradle 8.4!

Here are the highlights of this release:
 - Compiling and testing with Java 21
 - Faster Java compilation on Windows
 - Role focused dependency configurations creation

For more details see https://docs.gradle.org/8.4/release-notes.html

To honour the JVM settings for this build a single-use Daemon process will be forked. For more on this, please refer to https://docs.gradle.org/8.4/userguide/gradle_daemon.html#sec:disabling_the_daemon in the Gradle documentation.
Daemon will be stopped at the end of the build 
Configuration on demand is an incubating feature.

FAILURE: Build failed with an exception.

* Where:
Build file '/build/source/build.gradle.kts' line: 1

* What went wrong:
Plugin [id: 'org.jetbrains.kotlin.multiplatform', version: '1.6.0', apply: false] was not found in any of the following sources:

- Gradle Core Plugins (plugin is not in 'org.gradle' namespace)
- Plugin Repositories (could not resolve plugin artifact 'org.jetbrains.kotlin.multiplatform:org.jetbrains.kotlin.multiplatform.gradle.plugin:1.6.0')
  Searched in the following repositories:
    Gradle Central Plugin Repository

* Try:
> Run with --stacktrace option to get the stack trace.
> Run with --info or --debug option to get more log output.
> Run with --scan to get full insights.
> Get more help at https://help.gradle.org.

BUILD FAILED in 18s
make: *** [Makefile:37: all] Error 1
error: builder for '/nix/store/gnq9ssrj06sspzk8yaljiwc8hq5dxgqb-wraith-master-1.2.1.drv' failed with exit code 2;
       last 10 log lines:
       >     Gradle Central Plugin Repository
       >
       > * Try:
       > > Run with --stacktrace option to get the stack trace.
       > > Run with --info or --debug option to get more log output.
       > > Run with --scan to get full insights.
       > > Get more help at https://help.gradle.org.
       >
       > BUILD FAILED in 18s
       > make: *** [Makefile:37: all] Error 1
       For full logs, run 'nix log /nix/store/gnq9ssrj06sspzk8yaljiwc8hq5dxgqb-wraith-master-1.2.1.drv'.
```
