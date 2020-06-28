From: "kevingriffin" <kevingriffin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pythonPackages.pyscard: 1.9.9 Doesn't build on macOS Catalina
Date: Sun, 28 Jun 2020 11:00:15 +0000
Message-ID: <91716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91716
X-GitHub-Login: kevingriffin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The Python package pyscard version 1.9.9 doesn't build on Darwin.

**To Reproduce**
Steps to reproduce the behavior:
`nix-env -iA pythonPackages.pyscard` on Darwin

**Expected behavior**
pyscard is successfully installed


This seems to have been introduced with the update to version 1.9.9 of the package. Previously, a [patch](https://github.com/NixOS/nixpkgs/blob/59e9e56f92df9218919a9201af9b32d18b46a8db/pkgs/development/python-modules/pyscard/ignore-macos-bug.patch) was provided to work around a [buggy error message that's checked during tests of the module](https://github.com/LudovicRousseau/pyscard/blob/62e675028086c75656444cc21d563d9f08ebf8e7/test/test_SCardGetErrorMessage.py#L33-L39).

This test was [refactored](https://github.com/LudovicRousseau/pyscard/commit/62e675028086c75656444cc21d563d9f08ebf8e7) in the 1.9.9 release to better detect old versions of macOS and OS X.

As such, the patch stopped applying. The patch was retained in the tree but had its usage removed in this [commit](https://github.com/NixOS/nixpkgs/commit/be620532dbd986021d59f288ed29ae341ff65b0b), in response to an [issue opened on pyscard](https://github.com/LudovicRousseau/pyscard/issues/77). While this fixed the case for building on some platforms, python from nix on modern macOS still emits a value that causes tests to fail.

The following program demonstrates that python from nixpkgs will still report a version that will cause the test to believe it needs to check against the misspelling:

```shell
nix run nixpkgs.python -c python -c '                                                                                                                            (2m 644ms)
     from distutils.util import get_platform
     print get_platform()'
macosx-10.12-x86_64
```

However, modern macOS will emit the correctly-spelled message, causing this test to fail.

**Notify maintainers**
@layus @marsam 

**Metadata**
 - system: `"x86_64-darwin"`
 - host os: `Darwin 19.5.0, macOS 10.15.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.6`
 - channels(root): `""`
 - channels(kevin): `"darwin, nixpkgs-20.03pre215268.fb35d792b85, nixpkgs-unstable-20.09pre231837.2cd2e7267e5"`
 - nixpkgs: `/Users/kevin/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/91716
