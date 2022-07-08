From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.xnu: fix build on aarch64-darwin
Date: Fri, 08 Jul 2022 19:07:16 +0000
Message-ID: <179921.c1179285477@nixpkgs.nixlore.dev>
In-Reply-To: <179921@nixpkgs.nixlore.dev>
References: <179921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179921#issuecomment-1179285477
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks on x86_64-darwin:
```
building '/nix/store/ijg4b4c295n4phz1g0j3ayn5b8djcfw5-xnu-3789.70.16.drv'...
unpacking sources
unpacking source archive /nix/store/58mgs7ibfmbfsn5qc1ljv2s7bvi8rncw-xnu-3789.70.16.tar.gz
source root is xnu-3789.70.16
setting SOURCE_DATE_EPOCH to timestamp 1503426506 of file xnu-3789.70.16/osfmk/x86_64/idt64.s
patching sources
applying patch /nix/store/yhhwdxmfjs0xvqmyqnlibkhxpcbyp3h9-python3.patch
patching file bsd/kern/makekdebugevents.py
substituteStream(): WARNING: pattern '-Werror ' doesn't match anything in file 'makedefs/MakeInc.cmd'
substituteStream(): WARNING: pattern '/usr/local/include' doesn't match anything in file 'libsyscall/xcodescripts/mach_install_mig.sh'
substituteStream(): WARNING: pattern ' -o 0' doesn't match anything in file 'libsyscall/xcodescripts/mach_install_mig.sh'
substituteStream(): WARNING: pattern 'MACHINE_ARCH=armv7' doesn't match anything in file 'libsyscall/xcodescripts/mach_install_mig.sh'
substitute(): ERROR: file 'iokit/DriverKit/Makefile' does not exist
error: builder for '/nix/store/ijg4b4c295n4phz1g0j3ayn5b8djcfw5-xnu-3789.70.16.drv' failed with exit code 1
```
