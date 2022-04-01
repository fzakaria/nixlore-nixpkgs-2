From: "kubukoz" <kubukoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bloop: fix hashes for the v1.4.13
Date: Fri, 01 Apr 2022 22:19:14 +0000
Message-ID: <166874.c1086379568@nixpkgs.nixlore.dev>
In-Reply-To: <166874@nixpkgs.nixlore.dev>
References: <166874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166874#issuecomment-1086379568
X-GitHub-Login: kubukoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm actually not able to build this on Darwin at all...

I think this may be related to https://github.com/NixOS/nixpkgs/pull/163924, but it'll take a while until I can build a version that has both 😅

update: managed to build from a previous commit

log
```
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
building
no Makefile, doing nothing
@nix { "action": "setPhase", "phase": "installPhase" }
installing
Downloaded 1 missing file(s) / 62
Downloaded 2 missing file(s) / 62
Downloaded 3 missing file(s) / 62
Downloaded 4 missing file(s) / 62
Downloaded 5 missing file(s) / 62
Downloaded 6 missing file(s) / 62
Downloaded 7 missing file(s) / 62
Downloaded 8 missing file(s) / 62
Downloaded 9 missing file(s) / 62
Downloaded 10 missing file(s) / 62
Downloaded 11 missing file(s) / 62
Downloaded 12 missing file(s) / 62
Downloaded 13 missing file(s) / 62
Downloaded 14 missing file(s) / 62
Downloaded 15 missing file(s) / 62
Downloaded 16 missing file(s) / 62
Downloaded 17 missing file(s) / 62
Downloaded 18 missing file(s) / 62
Downloaded 19 missing file(s) / 62
Downloaded 20 missing file(s) / 62
Downloaded 21 missing file(s) / 62
Downloaded 22 missing file(s) / 62
Downloaded 23 missing file(s) / 62
Downloaded 24 missing file(s) / 62
Downloaded 25 missing file(s) / 62
Downloaded 26 missing file(s) / 62
Downloaded 27 missing file(s) / 62
Downloaded 28 missing file(s) / 62
Downloaded 29 missing file(s) / 62
Downloaded 30 missing file(s) / 62
Downloaded 31 missing file(s) / 62
Downloaded 32 missing file(s) / 62
Downloaded 33 missing file(s) / 62
Downloaded 34 missing file(s) / 62
Downloaded 35 missing file(s) / 62
Downloaded 36 missing file(s) / 62
Downloaded 37 missing file(s) / 62
Downloaded 38 missing file(s) / 62
Downloaded 39 missing file(s) / 62
Downloaded 40 missing file(s) / 62
Downloaded 41 missing file(s) / 62
Downloaded 42 missing file(s) / 62
Downloaded 43 missing file(s) / 62
Downloaded 44 missing file(s) / 62
Downloaded 45 missing file(s) / 62
Downloaded 46 missing file(s) / 62
Downloaded 47 missing file(s) / 62
Downloaded 48 missing file(s) / 62
Downloaded 49 missing file(s) / 62
Downloaded 50 missing file(s) / 62
Downloaded 51 missing file(s) / 62
Downloaded 52 missing file(s) / 62
Downloaded 53 missing file(s) / 62
Downloaded 54 missing file(s) / 62
Downloaded 55 missing file(s) / 62
Downloaded 56 missing file(s) / 62
Downloaded 57 missing file(s) / 62
Downloaded 58 missing file(s) / 62
Downloaded 59 missing file(s) / 62
Downloaded 60 missing file(s) / 62
Downloaded 61 missing file(s) / 62
Downloaded 62 missing file(s) / 62
Exception in thread "main" java.nio.file.FileSystemException: /var/empty/Library: Operation not permitted
        at java.base/sun.nio.fs.UnixException.translateToIOException(UnixException.java:100)
        at java.base/sun.nio.fs.UnixException.rethrowAsIOException(UnixException.java:106)
        at java.base/sun.nio.fs.UnixException.rethrowAsIOException(UnixException.java:111)
        at java.base/sun.nio.fs.UnixFileSystemProvider.createDirectory(UnixFileSystemProvider.java:398)
        at java.base/java.nio.file.Files.createDirectory(Files.java:700)
        at java.base/java.nio.file.Files.createAndCheckIsDirectory(Files.java:807)
        at java.base/java.nio.file.Files.createDirectories(Files.java:793)
        at coursier.paths.Util.createDirectories(Util.java:81)
        at coursier.paths.CoursierPaths.computeCacheDirectory(CoursierPaths.java:62)
        at coursier.paths.CoursierPaths.computeArchiveCacheDirectory(CoursierPaths.java:43)
        at coursier.paths.CoursierPaths.archiveCacheDirectory(CoursierPaths.java:84)
        at coursier.paths.CachePath.defaultArchiveCacheDirectory(CachePath.java:109)
        at coursier.cache.CacheDefaults$.archiveCacheLocation$lzycompute(CacheDefaults.scala:18)
        at coursier.cache.CacheDefaults$.archiveCacheLocation(CacheDefaults.scala:18)
        at coursier.cache.ArchiveCache$.apply(ArchiveCache.scala:141)
        at coursier.install.InstallDir$.apply(InstallDir.scala:56)
        at coursier.cli.install.SharedInstallParams.installDir(SharedInstallParams.scala:24)
        at coursier.cli.install.Install$.run(Install.scala:53)
        at coursier.cli.install.Install$.run(Install.scala:21)
        at caseapp.core.app.CaseApp.main(CaseApp.scala:149)
        at caseapp.core.app.CommandsEntryPoint.main(CommandsEntryPoint.scala:109)
        at coursier.cli.Coursier$.main(Coursier.scala:115)
        at coursier.cli.Coursier.main(Coursier.scala)
        at java.base/jdk.internal.reflect.NativeMethodAccessorImpl.invoke0(Native Method)
        at java.base/jdk.internal.reflect.NativeMethodAccessorImpl.invoke(NativeMethodAccessorImpl.java:77)
        at java.base/jdk.internal.reflect.DelegatingMethodAccessorImpl.invoke(DelegatingMethodAccessorImpl.java:43)
        at java.base/java.lang.reflect.Method.invoke(Method.java:568)
        at coursier.bootstrap.launcher.a.a(Unknown Source)
        at coursier.bootstrap.launcher.Launcher.main(Unknown Source)
```
