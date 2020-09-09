From: "jacereda" <jacereda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't build nim programs using nimble
Date: Wed, 09 Sep 2020 21:11:45 +0000
Message-ID: <97601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97601
X-GitHub-Login: jacereda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Invoking a nimble build yields the following error on NixOS/x64:
```
    Error: Could not read package info file in /tmp/foo/foo.nimble;
        ...   Reading as ini file failed with:
        ...     Invalid section: .
        ...   Evaluating as NimScript file failed with:
        ...     /tmp/foo/foo_19831.nims(1, 8) Warning: imported and not used: 'system' [UnusedImport]
        ... /tmp/foo/foo_19831.nims(5, 22) Warning: imported and not used: 'strutils' [UnusedImport]
        ... printPkgInfo() failed.
```
**To Reproduce**
Steps to reproduce the behavior:
``` shell
jacereda@imac:~]$ cd /tmp/foo

[jacereda@imac:/tmp/foo]$ nimble init
      Info: Package initialisation requires info which could not be inferred.
        ... Default values are shown in square brackets, press
        ... enter to use them.
      Using "foo" for new package name
      Using Jorge Acereda for new package author
      Using "src" for new package source directory
    Prompt: Package type?
        ... Library - provides functionality for other packages.
        ... Binary  - produces an executable for the end-user.
        ... Hybrid  - combination of library and binary
        ... For more information see https://goo.gl/cm2RX5
     Select Cycle with 'Tab', 'Enter' when done
    Answer: library
    Prompt: Initial version of package? [0.1.0]
    Answer:
    Prompt: Package description? [A new awesome nimble package]
    Answer:
    Prompt: Package License?
        ... This should ideally be a valid SPDX identifier. See https://spdx.org/licenses/.
     Select Cycle with 'Tab', 'Enter' when done
    Answer: MIT
    Prompt: Package Backend?
        ... c    - Compile using C backend.
        ... cpp  - Compile using C++ backend.
        ... objc - Compile using Objective-C backend.
        ... js   - Compile using JavaScript backend.
     Select Cycle with 'Tab', 'Enter' when done
    Answer: c
    Prompt: Lowest supported Nim version? [1.2.6]
    Answer:
   Success: Package foo created successfully

[jacereda@imac:/tmp/foo]$ nimble build
     Error: Could not read package info file in /tmp/foo/foo.nimble;
        ...   Reading as ini file failed with:
        ...     Invalid section: .
        ...   Evaluating as NimScript file failed with:
        ...     /tmp/foo/foo_19831.nims(1, 8) Warning: imported and not used: 'system' [UnusedImport]
        ... /tmp/foo/foo_19831.nims(5, 22) Warning: imported and not used: 'strutils' [UnusedImport]
        ... printPkgInfo() failed.


```
**Expected behavior**
The package should be built.

**Notify maintainers**

@ehmry

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.63, NixOS, 21.03.git.76eb09d79ecM (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(root): `"nixos-19.09.2284.bf7c0f0461e"`
 - nixpkgs: `/home/jacereda/nixpkgs`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/97601
