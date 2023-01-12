From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qgis, qgis-ltr: fix dependencies on darwin
Date: Thu, 12 Jan 2023 11:20:49 +0000
Message-ID: <157862.c1380181739@nixpkgs.nixlore.dev>
In-Reply-To: <157862@nixpkgs.nixlore.dev>
References: <157862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157862#issuecomment-1380181739
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> .app built with cmake debug crashes with the following, leading me to ask a basic question that's above my knowledge of nix and macos internals -- do these `libsystem` dylibs need to be nix-specific ones? The dylibs being referenced here in the crash reports are definitely in /usr/lib, but I'm not sure how much is supposed to get swapped out from the darwin bootstrap.
>
> ```
> ...
> Time Awake Since Boot: 1300000 seconds
> Time Since Wake:       65887 seconds
> 
> System Integrity Protection: enabled
> 
> Notes:
> dyld_process_snapshot_create_for_process failed with 5
> 
> Crashed Thread:        0  Dispatch queue: com.apple.main-thread
> 
> Exception Type:        EXC_CRASH (SIGABRT)
> Exception Codes:       0x0000000000000000, 0x0000000000000000
> 
> Error Formulating Crash Report:
> dyld_process_snapshot_create_for_process failed with 5
> 
> Kernel Triage:
> VM - pmap_enter retried due to resource shortage
> VM - pmap_enter retried due to resource shortage
> VM - pmap_enter retried due to resource shortage
> VM - pmap_enter retried due to resource shortage
> VM - pmap_enter retried due to resource shortage
> 
> 
> Thread 0 Crashed::  Dispatch queue: com.apple.main-thread
> 0   libsystem_kernel.dylib        	       0x19fa4e1b0 __pthread_kill + 8
> 1   libsystem_pthread.dylib       	       0x19fa84cec pthread_kill + 288
> 2   libsystem_c.dylib             	       0x19f9be2c8 abort + 180
> 3   ???                           	       0x1048d4674 myMessageOutput(QtMsgType, QMessageLogContext const&, QString const&) + 1332
> 4   ???                           	       0x1072ac948 ???
> 5   ???                           	       0x1072a7a30 ???
> 6   ???                           	       0x107570064 QMessageLogger::fatal(char const*, ...) const + 56
> 7   ???                           	       0x106d7af5c QGuiApplicationPrivate::createPlatformIntegration() + 7296
> 8   ???                           	       0x106d7af80 QGuiApplicationPrivate::createEventDispatcher() + 36
> 9   ???                           	       0x107478554 QCoreApplicationPrivate::init() + 1472
> 10  ???                           	       0x106d752ec QGuiApplicationPrivate::init() + 68
> 11  ???                           	       0x1052605fc QApplicationPrivate::init() + 52
> 12  ???                           	       0x1052605b0 QApplication::QApplication(int&, char**, int) + 164
> 13  ???                           	       0x10ea28228 QgsApplication::QgsApplication(int&, char**, bool, QString const&, QString const&) + 60
> 14  ???                           	       0x1048d71a4 main + 10976
> 15  dyld                          	       0x19f75be50 start + 2544
> 
> ...
> Binary Images:
>        0x19fa45000 -        0x19fa7dff3 libsystem_kernel.dylib (*) <aebf397e-e2ef-3a49-be58-23d4558511f6> /usr/lib/system/libsystem_kernel.dylib
>        0x19fa7e000 -        0x19fa8affb libsystem_pthread.dylib (*) <132084c6-c347-3489-9ac2-fcaad21cdb73> /usr/lib/system/libsystem_pthread.dylib
>        0x19f945000 -        0x19f9c5ff3 libsystem_c.dylib (*) <756cd0d2-3241-3a74-8c59-02632dcee221> /usr/lib/system/libsystem_c.dylib
>                0x0 - 0xffffffffffffffff ??? (*) <00000000-0000-0000-0000-000000000000> ???
>        0x19f756000 -        0x19f7e0b63 dyld (*) <487cfdeb-9b07-39bf-bfb9-970b61aea2d1> /usr/lib/dyld
> ...
> ```
My guess will be that it should be nixpkgs provided libs. @NixOS/darwin-maintainers would you please help us with that ?
