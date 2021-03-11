From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mono is broken on aarch64-linux
Date: Thu, 11 Mar 2021 15:51:41 +0000
Message-ID: <115958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115958
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
`mono` looks frequently (and currently) broken on aarch64:
https://hydra.nixos.org/job/nixpkgs/trunk/mono.aarch64-linux

Perhaps the build is flaky?

![image](https://user-images.githubusercontent.com/641278/110814489-7dd7ea80-8257-11eb-832d-569a6ee583ca.png)

I see some stuff like this in the log in the failing cases:
```
mkdir -p -- build/deps
/nix/store/j1wvpskk5wkp5ji42in212csp8095k7k-bash-4.4-p23/bin/bash: mono: command not found
make[6]: *** [build/profiles/basic.make:121: build/deps/basic-profile-check.exe] Error 127
*** The runtime 'mono' doesn't appear to be usable.
*** Trying the 'monolite-linux/B886E13F-6276-4BE5-85F8-C6BF5EDBD200' directory.
Microsoft (R) Visual C# Compiler version 2.8.2.62916 (2ad4aabc)
Copyright (C) Microsoft Corporation. All rights reserved.

Microsoft (R) Visual C# Compiler version 2.8.2.62916 (2ad4aabc)
Copyright (C) Microsoft Corporation. All rights reserved.

rm: cannot remove './/build/gensources.exe': No such file or directory
mkdir -p -- ../../class/lib/basic/tmp/
CSC     [basic] Mono.Cecil.dll
```
**Notify maintainers**

@thoughtpolice @obadz

---
GitHub: https://github.com/NixOS/nixpkgs/issues/115958
