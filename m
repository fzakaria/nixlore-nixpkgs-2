From: "bergkvist" <bergkvist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python39: backport patch to accomodate system library changes in Big Sur
Date: Wed, 24 Nov 2021 23:57:13 +0000
Message-ID: <146477.c978498923@nixpkgs.nixlore.dev>
In-Reply-To: <146477@nixpkgs.nixlore.dev>
References: <146477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146477#issuecomment-978498923
X-GitHub-Login: bergkvist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### I've tested this and can confirm it is working.

My setup:

#### Build machine:
- macOS Catalina (Version 10.15 x86_64 Darwin 19.6.0) running in [KVM/QEMU](https://github.com/kholia/OSX-KVM) on a Manjaro host

default.nix:
```nix
let
  pkgs = import (fetchTarball "https://github.com/mweinelt/nixpkgs/archive/a43a2eacb322c3799aa6eadd0061db1a3c176b78.tar.gz") {};
in pkgs.python39
```

```sh
nix-build default.nix
nix-copy-closure --to 192.168.0.19 /nix/store/ysjpxinb0fhd9nl96z12r59sz1wpy8b0-python3-3.9.6
```

#### Test machine:
- macOS Big Sur (Version 11.6 x86_64 Darwin 20.6.0) - Macbook Pro from late 2019
```sh
$ /nix/store/ysjpxinb0fhd9nl96z12r59sz1wpy8b0-python3-3.9.6/bin/python3.9
Python 3.9.6 (default, Nov 24 2021, 22:30:15) 
[Clang 7.1.0 (tags/RELEASE_710/final)] on darwin
Type "help", "copyright", "credits" or "license" for more information.
>>> from ctypes.util import find_library; print(find_library('c'))
/usr/lib/libc.dylib
```

For comparison, we can use python39 from Nov 6th in nixpkgs:
```
$ nix-shell -p python39
$ which python
/nix/store/vxnbc6hyrafl7ndky87zfnlq5l06z3ra-python3-3.9.6/bin/python

$ python
Python 3.9.6 (default, Nov  6 2021, 01:30:49) 
[Clang 7.1.0 (tags/RELEASE_710/final)] on darwin
Type "help", "copyright", "credits" or "license" for more information.
>>> from ctypes.util import find_library; print(find_library('c'))
None
```

And as we can see, this patch makes find_library work for Python 3.9.6 on macOS Big Sur, which it doesn't in the version currently in nixpkgs.
