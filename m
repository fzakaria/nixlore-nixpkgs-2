From: "bergkvist" <bergkvist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python's ctypes broken on macOS Big Sur
Date: Sun, 18 Jul 2021 23:39:22 +0000
Message-ID: <105038.c882133849@nixpkgs.nixlore.dev>
In-Reply-To: <105038@nixpkgs.nixlore.dev>
References: <105038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105038#issuecomment-882133849
X-GitHub-Login: bergkvist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# MacOS Catalina vs MacOS Big Sur
I set up 2 virtual machines using [OSX-KVM](https://github.com/kholia/OSX-KVM). One with Catalina, and one with Big Sur. Then I installed the latest version of nixpkgs on both VMs.

The Python-version from nixpkgs is exactly the same - but the behaviour when using ctypes.util.find_library is different.

## MacOS Catalina
- *OS: macOS Catalina 10.15.7 19H15 x86_64*
- *Kernel: 19.6.0*
```zsh
tobias@Catalina ~ % nix-shell -p python39 --run "which python"
/nix/store/1z0mfkg7hvdh0yzv0gljxpqplv69b4mk-python3-3.9.4/bin/python

tobias@Catalina ~ % nix-shell -p python39 --run "python -c 'import ctypes.util; print(ctypes.util.find_library(\"c\"))'"
/usr/lib/libc.dylib
```

## MacOS Big Sur
- *OS: macOS 11.4 20F71 x86_64*
- *Kernel: 20.5.0*
```zsh
tobias@BigSur ~ % nix-shell -p python39 --run "which python"                                                          
/nix/store/1z0mfkg7hvdh0yzv0gljxpqplv69b4mk-python3-3.9.4/bin/python

tobias@BigSur ~ % nix-shell -p python39 --run "python -c 'import ctypes.util; print(ctypes.util.find_library(\"c\"))'"
None
```
