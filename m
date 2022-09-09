From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dolphin-emu-beta: fix darwin build
Date: Fri, 09 Sep 2022 14:42:45 +0000
Message-ID: <190373.c1242062358@nixpkgs.nixlore.dev>
In-Reply-To: <190373@nixpkgs.nixlore.dev>
References: <190373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190373#issuecomment-1242062358
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Configure passes now, but build fails:
```
In file included from /tmp/nix-build-dolphin-emu-5.0-16793.drv-0/source/Source/Core/DiscIO/Blob.cpp:24:
In file included from /tmp/nix-build-dolphin-emu-5.0-16793.drv-0/source/Source/Core/DiscIO/WIABlob.h:19:
/tmp/nix-build-dolphin-emu-5.0-16793.drv-0/source/Source/Core/DiscIO/WIACompression.h:11:10: fatal error: 'bzlib.h' file not found
#include <bzlib.h>
         ^~~~~~~~~
1 error generated.
make[2]: *** [Source/Core/DiscIO/CMakeFiles/discio.dir/build.make:76: Source/Core/DiscIO/CMakeFiles/discio.dir/Blob.cpp.o] Error 1
```
[pr190373_3b5dd51_dolphin-emu-beta.log](https://github.com/NixOS/nixpkgs/files/9536364/pr190373_3b5dd51_dolphin-emu-beta.log)

Adding `bzip2` to the `buildInputs` makes it build for me.
