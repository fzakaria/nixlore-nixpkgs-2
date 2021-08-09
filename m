From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] webkitgtk: fix build on aarch64-darwin
Date: Mon, 09 Aug 2021 05:24:51 +0000
Message-ID: <132273.c894960018@nixpkgs.nixlore.dev>
In-Reply-To: <132273@nixpkgs.nixlore.dev>
References: <132273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132273#issuecomment-894960018
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be the culprit
```
FAILED: Source/JavaScriptCore/shell/CMakeFiles/jsc.dir/__/jsc.cpp.o
```

Here are the full logs

```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/bagi53r6i9xn3mmwvryd1n3n2df5j61i-webkitgtk-2.32.3.tar.xz
source root is webkitgtk-2.32.3
setting SOURCE_DATE_EPOCH to timestamp 1627035396 of file webkitgtk-2.32.3/Source/WebKit/gtk/NEWS
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
applying patch /nix/store/lwv6vz8xxriyv46k0gvmawgs3gk3rnrc-attachment.cgi?id=428797
patching file Source/WebCore/platform/graphics/ColorComponents.h
applying patch /nix/store/xpfbg18xn85ljyzl4rdz8nsgxnzbdc9n-428774.patch
patching file Source/WebKit/NetworkProcess/ServiceWorker/WebSWOriginStore.cpp
patching file Source/WebKit/Platform/IPC/IPCSemaphore.cpp
patching file Source/WebKit/Platform/IPC/IPCSemaphore.h
patching file Source/WebKit/Platform/SharedMemory.h
patching file Source/WebKit/UIProcess/VisitedLinkStore.cpp
applying patch /nix/store/rmj7ba3v1q87qlgfdhqwmfz9nzlzmbpr-attachment.cgi?id=428776
patching file Source/WTF/wtf/PlatformHave.h
applying patch /nix/store/3m30kfmazjyznygjbxyxns027iirr2yn-attachment.cgi?id=428778
patching file Source/WebKit/Platform/IPC/unix/ConnectionUnix.cpp
patching script interpreter paths in .
./Tools/glib/generate-inspector-gresource-manifest.py: interpreter directive changed from "#!/usr/bin/env
./Tools/gtk/install-dependencies: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/
./Tools/TestWebKitAPI/Tests/WebKitGLib/resources/generate-test-cert.sh: interpreter directive changed from
./Tools/TestWebKitAPI/Scripts/generate-unified-sources.sh: interpreter directive changed from "#!/bin/sh"
./Tools/TestWebKitAPI/Scripts/check-xcfilelists.sh: interpreter directive changed from "#!/bin/sh" to "/ni
./Tools/gtkdoc/generate-gtkdoc: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store
./Source/WebKit/SwiftOverlay/SwiftOverlay/install-swiftmodules.sh: interpreter directive changed from "#!/
./Source/WebKit/Scripts/generate-unified-sources.sh: interpreter directive changed from "#!/bin/sh" to "/n
./Source/WebKit/Scripts/postprocess-header-rule: interpreter directive changed from "#!/bin/bash" to "/nix
...skipping...
#if OS(DARWIN) && TARGET_OS_TV
                  ^
DerivedSources/ForwardingHeaders/wtf/PlatformOS.h:77:19: warning: 'TARGET_OS_WATCH' is not defined, evalua
#if OS(DARWIN) && TARGET_OS_WATCH
                  ^
3 warnings generated.
^M[861/4574] Linking CXX shared library lib/libjavascriptcoregtk-4.0.18.18.7.dylib^M[862/4574] Linking CXX
FAILED: Source/JavaScriptCore/shell/CMakeFiles/jsc.dir/__/jsc.cpp.o
/nix/store/jx31ah14p6pf488i7wwd88y2izmxi0wj-clang-wrapper-7.1.0/bin/clang++ -DBUILDING_GTK__=1 -DBUILDING_
In file included from ../Source/JavaScriptCore/jsc.cpp:23:
In file included from ../Source/JavaScriptCore/config.h:33:
In file included from ../Source/JavaScriptCore/runtime/JSExportMacros.h:32:
In file included from DerivedSources/ForwardingHeaders/wtf/ExportMacros.h:32:
In file included from DerivedSources/ForwardingHeaders/wtf/Platform.h:44:
DerivedSources/ForwardingHeaders/wtf/PlatformOS.h:67:20: warning: 'TARGET_OS_IOS' is not defined, evaluate
#if OS(DARWIN) && (TARGET_OS_IOS && !(defined(TARGET_OS_MACCATALYST) && TARGET_OS_MACCATALYST))
                   ^
DerivedSources/ForwardingHeaders/wtf/PlatformOS.h:72:19: warning: 'TARGET_OS_TV' is not defined, evaluates
#if OS(DARWIN) && TARGET_OS_TV
                  ^
DerivedSources/ForwardingHeaders/wtf/PlatformOS.h:77:19: warning: 'TARGET_OS_WATCH' is not defined, evalua
#if OS(DARWIN) && TARGET_OS_WATCH
                  ^
In file included from ../Source/JavaScriptCore/jsc.cpp:129:
DerivedSources/ForwardingHeaders/wtf/spi/darwin/ProcessMemoryFootprint.h:61:13: error: use of undeclared i
        if (proc_pid_rusage(getpid(), RUSAGE_INFO_V0, (rusage_info_t *)&rusage))
            ^
3 warnings and 1 error generated.
ninja: build stopped: subcommand failed.
```

I closed the shell by mistake, let me know if you need more details on the file structure (it might be an error due to a wrong path).
