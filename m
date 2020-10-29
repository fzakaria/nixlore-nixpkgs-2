From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: implementation of cr16 cross-compile
Date: Thu, 29 Oct 2020 15:15:46 +0000
Message-ID: <102049.c718821403@nixpkgs.nixlore.dev>
In-Reply-To: <102049@nixpkgs.nixlore.dev>
References: <102049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102049#issuecomment-718821403
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GCC builds but cannot produce executables
```
$ nix-build -A pkgsCross.cr16.hello   
these derivations will be built:
  /nix/store/qkqz7wpmszv8l48xkcb4w2shp1x3ygq1-hello-2.10-cr16-elf.drv
building '/nix/store/qkqz7wpmszv8l48xkcb4w2shp1x3ygq1-hello-2.10-cr16-elf.drv'...
unpacking sources
unpacking source archive /nix/store/3x7dwzq014bblazs7kq20p9hyzz0qh8g-hello-2.10.tar.gz
source root is hello-2.10
setting SOURCE_DATE_EPOCH to timestamp 1416139241 of file hello-2.10/ChangeLog
patching sources
updateAutotoolsGnuConfigScriptsPhase
Updating Autotools / GNU config script to a newer upstream version: ./build-aux/config.sub
Updating Autotools / GNU config script to a newer upstream version: ./build-aux/config.guess
configuring
configure flags: --disable-dependency-tracking --prefix=/nix/store/6l4kqxw7ngsmn8zrcb9frig2m5n3ckbn-hello-2.10-cr16-elf --build=x86_64-apple-darwin --host=cr16-elf
checking for a BSD-compatible install... /nix/store/g77kammvqqn63v01ppig43m2yn2s1lqd-coreutils-8.31/bin/install -c
checking whether build environment is sane... yes
checking for cr16-elf-strip... cr16-elf-strip
checking for a thread-safe mkdir -p... /nix/store/g77kammvqqn63v01ppig43m2yn2s1lqd-coreutils-8.31/bin/mkdir -p
checking for gawk... gawk
checking whether make sets $(MAKE)... yes
checking whether make supports nested variables... yes
checking for cr16-elf-gcc... cr16-elf-gcc
checking whether the C compiler works... no
configure: error: in `/private/tmp/nix-build-hello-2.10-cr16-elf.drv-0/hello-2.10':
configure: error: C compiler cannot create executables
See `config.log' for more details
builder for '/nix/store/qkqz7wpmszv8l48xkcb4w2shp1x3ygq1-hello-2.10-cr16-elf.drv' failed with exit code 77
error: build of '/nix/store/qkqz7wpmszv8l48xkcb4w2shp1x3ygq1-hello-2.10-cr16-elf.drv' faile
```
