From: "NANASHI0X74" <NANASHI0X74@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Flutter: 3.0.4 -> 3.3.3, flutter.dart: 2.17.5 -> 2.18.2, add a flutter2 package for "legacy" dependents
Date: Thu, 01 Sep 2022 19:37:20 +0000
Message-ID: <189338.c1234701169@nixpkgs.nixlore.dev>
In-Reply-To: <189338@nixpkgs.nixlore.dev>
References: <189338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189338#issuecomment-1234701169
X-GitHub-Login: NANASHI0X74
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't build currently:
```
$ nix-build /nix/store/90vj9b32w9q9dx63b3d6kmfbx85cmvlk-flutter-3.3.0-unwrapped.drv 
this derivation will be built:
  /nix/store/90vj9b32w9q9dx63b3d6kmfbx85cmvlk-flutter-3.3.0-unwrapped.drv
building '/nix/store/90vj9b32w9q9dx63b3d6kmfbx85cmvlk-flutter-3.3.0-unwrapped.drv'...
unpacking sources
unpacking source archive /nix/store/k0h6gcips67gj5r7ca1d7g99rdbbddcn-flutter_linux_3.3.0-stable.tar.xz
source root is flutter
setting SOURCE_DATE_EPOCH to timestamp 1661879220 of file flutter/.pub-cache/hosted/pub.dartlang.org/.cache/vector_math-versions.json
unpackPhase completed in 30 seconds
patching sources
applying patch /nix/store/2a5mrbr5scfvmbbjcfbn9ckac7bsyphz-disable-auto-update.patch
patching file bin/internal/shared.sh
patching file packages/flutter_tools/lib/src/runner/flutter_command_runner.dart
applying patch /nix/store/z2v0v71ba751ybmj3knf15lyybp13ny5-git-dir.patch
patching file dev/bots/prepare_package.dart
patching file packages/flutter_tools/lib/src/commands/downgrade.dart
patching file packages/flutter_tools/lib/src/version.dart
applying patch /nix/store/ym3mz067l0k2rri7vq6djjx72v1mklz8-move-cache.patch
patching file packages/flutter_tools/lib/src/asset.dart
patching file packages/flutter_tools/lib/src/cache.dart
patching file packages/flutter_tools/lib/src/artifacts.dart
patching file packages/flutter_tools/test/general.shard/artifacts_test.dart
patching script interpreter paths in ./bin/
./bin/cache/artifacts/gradle_wrapper/gradlew: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/1b9p07z77phvv2hf6gm9f28syp39f1ag-bash-5.1-p16/bin/bash"
./bin/flutter: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/1b9p07z77phvv2hf6gm9f28syp39f1ag-bash-5.1-p16/bin/bash"
./bin/dart: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/1b9p07z77phvv2hf6gm9f28syp39f1ag-bash-5.1-p16/bin/bash"
./bin/internal/update_dart_sdk.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/1b9p07z77phvv2hf6gm9f28syp39f1ag-bash-5.1-p16/bin/bash"
configuring
no configure script, doing nothing
building
/build/flutter/packages/flutter_tools /build/flutter
Resolving dependencies... 
  pedantic 1.11.1 (discontinued replaced by lints)
Got dependencies!
/build/flutter
Info: Compiling without sound null safety
Error: Error when reading 'packages/flutter_tools/.packages': No such file or directory
Error: Couldn't resolve the package 'flutter_tools' in 'package:flutter_tools/executable.dart'.
packages/flutter_tools/bin/flutter_tools.dart:7:8: Error: Not found: 'package:flutter_tools/executable.dart'
import 'package:flutter_tools/executable.dart' as executable;
       ^
packages/flutter_tools/bin/flutter_tools.dart:10:14: Error: Method not found: 'main'.
  executable.main(args);
             ^^^^
error: builder for '/nix/store/90vj9b32w9q9dx63b3d6kmfbx85cmvlk-flutter-3.3.0-unwrapped.drv' failed with exit code 254;
       last 10 log lines:
       > /build/flutter
       > Info: Compiling without sound null safety
       > Error: Error when reading 'packages/flutter_tools/.packages': No such file or directory
       > Error: Couldn't resolve the package 'flutter_tools' in 'package:flutter_tools/executable.dart'.
       > packages/flutter_tools/bin/flutter_tools.dart:7:8: Error: Not found: 'package:flutter_tools/executable.dart'
       > import 'package:flutter_tools/executable.dart' as executable;
       >        ^
       > packages/flutter_tools/bin/flutter_tools.dart:10:14: Error: Method not found: 'main'.
       >   executable.main(args);
       >              ^^^^
       For full logs, run 'nix log /nix/store/90vj9b32w9q9dx63b3d6kmfbx85cmvlk-flutter-3.3.0-unwrapped.drv'.
```

I wanted to debug this by running buildPhase in a nix-shell for flutter, but for some reason that doesn't work:
```
$ nix-shell /nix/store/90vj9b32w9q9dx63b3d6kmfbx85cmvlk-flutter-3.3.0-unwrapped.drv
warning: Nix search path entry '/nix/store/mvpahh0v6r5hmvnbbj386b855qmshxna-source/overlays' does not exist, ignoring

[nix-shell:~/Documents/projects/nixpkgs]$ cd flutter

[nix-shell:~/Documents/projects/nixpkgs/flutter]$ buildPhase 
```

I'll have to revisit this later, but help would be appreciated ^^
