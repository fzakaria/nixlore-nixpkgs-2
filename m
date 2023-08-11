From: "anpin" <anpin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Dotnet check hook fails with "The argument $pathToDll is invalid"
Date: Fri, 11 Aug 2023 15:39:12 +0000
Message-ID: <248553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248553
X-GitHub-Login: anpin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Dotnet check hook fails when using it with `dotnet-sdk_7`
```

@nix { "action": "setPhase", "phase": "checkPhase" }
running tests
Executing dotnetCheckHook
Test run for /build/rr9zx76lihliambph0zdd2k779iyin87-source/console-app-tests/bin/Release/net7.0/console-app-tests.dll (.NETCoreApp,Version=v7.0)
Microsoft (R) Test Execution Command Line Tool Version 17.6.3 (x64)
Copyright (c) Microsoft Corporation.  All rights reserved.

The argument /build/rr9zx76lihliambph0zdd2k779iyin87-source/console-app-tests/bin/Release/net7.0/console-app-tests.dll is invalid. Please use the /help option to check the list of valid arguments.
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. build the repro https://github.com/anpin/dotnet-check-repro 
 ``` nix build github:anpin/dotnet-check-repro ```

### Expected behavior
Test is passing 


### Notify maintainers

@mdarocha @IvarWithoutBones @corngood 

### Metadata
```console
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.4.6, NixOS, 23.11 (Tapir), 23.11.20230811.6121bde`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - channels(a): `"nixpkgs"`
 - channels(root): `"nixos"`
 - nixpkgs: `/home/a/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/248553
