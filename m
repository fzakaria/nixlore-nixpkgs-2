From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graalvmXX-ce: add sourcesPath parameter
Date: Wed, 15 Jun 2022 20:55:57 +0000
Message-ID: <168908.c1156924415@nixpkgs.nixlore.dev>
In-Reply-To: <168908@nixpkgs.nixlore.dev>
References: <168908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168908#issuecomment-1156924415
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using the following:
```nix
let
   graalvm17-ce-wasm = pkgs.graalvmCEPackages.mkGraal {
      config = {
         x86_64-darwin = {
            products = [ "graalvm-ce" "wasm-installable-svm" ];
            arch = "darwin-amd64";
         };
      };
      defaultVersion = "22.1.0";
      javaVersion = "17";
      #sourcesPath = /home/someone/graalvm11-ce-sources.json;
   };
in
...
```
and adding `graalvm17-ce-wasm` to my package list, attempting to update my system fails with:

```sh
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpackPhase completed in 34 seconds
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
@nix { "action": "setPhase", "phase": "fixupPhase" }
post-installation fixup
patching script interpreter paths in /nix/store/903rz4rfrh7khibmpzn9kwv3qsc64y85-graalvm17-ce-22.1.0
/nix/store/903rz4rfrh7khibmpzn9kwv3qsc64y85-graalvm17-ce-22.1.0/bin/jvisualvm: interpreter directive changed from "#!/bin/sh" to "/nix/store/8f6h1lp9i8s0pd31n220k9zh1ksb13ln-bash-5.1-p16/bin/sh"
...
/nix/store/903rz4rfrh7khibmpzn9kwv3qsc64y85-graalvm17-ce-22.1.0/lib/libawt.dylib: fixing dylib
/nix/store/903rz4rfrh7khibmpzn9kwv3qsc64y85-graalvm17-ce-22.1.0/lib/libosx.dylib: fixing dylib
/nix/store/903rz4rfrh7khibmpzn9kwv3qsc64y85-graalvm17-ce-22.1.0/lib/libosxapp.dylib: fixing dylib
patching script interpreter paths in /nix/store/1g0l5vv9k8avkxfiq1wh6nqp78d9a2wi-graalvm17-ce-22.1.0-lib
fixupPhase completed in 44 seconds
@nix { "action": "setPhase", "phase": "installCheckPhase" }
running install tests
Hello World
Testing Jshell
|  Welcome to JShell -- Version 17.0.3
|  For an introduction type: /help intro

jshell> $1 ==> 2

jshell> Exception in thread "main" java.lang.IllegalStateException: java.util.prefs.BackingStoreException: Synchronization failed for node '/tool/JShell/'
        at jdk.jshell/jdk.internal.jshell.tool.JShellToolBuilder$PreferencesStorage.flush(JShellToolBuilder.java:313)
        at jdk.jshell/jdk.internal.jshell.tool.JShellTool$ReplayableHistory.storeHistory(JShellTool.java:682)
        at jdk.jshell/jdk.internal.jshell.tool.JShellTool.start(JShellTool.java:998)
        at jdk.jshell/jdk.internal.jshell.tool.JShellToolBuilder.start(JShellToolBuilder.java:261)
        at jdk.jshell/jdk.internal.jshell.tool.JShellToolProvider.main(JShellToolProvider.java:120)
Caused by: java.util.prefs.BackingStoreException: Synchronization failed for node '/tool/JShell/'
        at java.prefs/java.util.prefs.MacOSXPreferences.flush(MacOSXPreferences.java:233)
        at jdk.jshell/jdk.internal.jshell.tool.JShellToolBuilder$PreferencesStorage.flush(JShellToolBuilder.java:311)
        ... 4 more
```

This same incantation seems to work okay on linux. Do you have a sense of why it's falling over for me on darwin? I'm using home-manager, if that helps.
