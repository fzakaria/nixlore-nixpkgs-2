From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnu-efi: 3.0.11 -> 3.0.14
Date: Sun, 08 May 2022 21:13:04 +0000
Message-ID: <171722.c1120487906@nixpkgs.nixlore.dev>
In-Reply-To: <171722@nixpkgs.nixlore.dev>
References: <171722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171722#issuecomment-1120487906
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
gcc -Os -fno-strict-aliasing -fno-tree-loop-distribute-patterns -fno-stack-protector -fshort-wchar -Wall -DEFIX64 -DEFI_FUNCTION_WRAPPER -m64 -mno-red-zone  -fpic -I/nix/store/xpbp4fg2mwmpa1q4cai1p76hf0kwrw13-gnu-efi-3.0.14/include/efi -I/nix/store/xpbp4fg2mwmpa1q4cai1p76hf0kwrw13-gnu-efi-3.0.14/include/efi/x86_64 -I/nix/store/xpbp4fg2mwmpa1q4cai1p76hf0kwrw13-gnu-efi-3.0.14/include/efi/protocol -I../include -I../refind -I../libeg -I../mok -I. -I./../include \
      -D__MAKEWITH_GNUEFI -c gnuefi-helper.c -o gnuefi-helper.o
In file included from gnuefi-helper.c:19:
DevicePathUtilities.h:229:3: error: conflicting types for 'EFI_DEVICE_PATH_UTILITIES_PROTOCOL'; have 'struct <anonymous>'
  229 | } EFI_DEVICE_PATH_UTILITIES_PROTOCOL;
      |   ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
In file included from /nix/store/xpbp4fg2mwmpa1q4cai1p76hf0kwrw13-gnu-efi-3.0.14/include/efi/efi.h:61,
                 from gnuefi-helper.h:24,
                 from gnuefi-helper.c:18:
/nix/store/xpbp4fg2mwmpa1q4cai1p76hf0kwrw13-gnu-efi-3.0.14/include/efi/efidevp.h:648:3: note: previous declaration of 'EFI_DEVICE_PATH_UTILITIES_PROTOCOL' with type 'EFI_DEVICE_PATH_UTILITIES_PROTOCOL' {aka 'struct _EFI_DEVICE_PATH_UTILITIES_PROTOCOL'}
  648 | } EFI_DEVICE_PATH_UTILITIES_PROTOCOL;
      |   ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
make[1]: *** [../Make.common:148: gnuefi-helper.o] Error 1
make[1]: Leaving directory '/build/refind-0.13.2/EfiLib'
make: *** [Makefile:86: gnuefi] Error 2
builder for '/nix/store/gz3r09gr194qlvv04k840336bwjc1kg8-refind-0.13.2.drv' failed with exit code 2
error: build of '/nix/store/gz3r09gr194qlvv04k840336bwjc1kg8-refind-0.13.2.drv' on 'ssh://nix-builder@helsinki-hydra-builder02.wg' failed: builder for '/nix/store/gz3r09gr194qlvv04k840336bwjc1kg8-refind-0.13.2.drv' failed with exit code 2
error: builder for '/nix/store/gz3r09gr194qlvv04k840336bwjc1kg8-refind-0.13.2.drv' failed with exit code 1;
       last 10 log lines:
       > In file included from /nix/store/xpbp4fg2mwmpa1q4cai1p76hf0kwrw13-gnu-efi-3.0.14/include/efi/efi.h:61,
       >                  from gnuefi-helper.h:24,
       >                  from gnuefi-helper.c:18:
       > /nix/store/xpbp4fg2mwmpa1q4cai1p76hf0kwrw13-gnu-efi-3.0.14/include/efi/efidevp.h:648:3: note: previous declaration of 'EFI_DEVICE_PATH_UTILITIES_PROTOCOL' with type 'EFI_DEVICE_PATH_UTILITIES_PROTOCOL' {aka 'struct _EFI_DEVICE_PATH_UTILITIES_PROTOCOL'}
       >   648 | } EFI_DEVICE_PATH_UTILITIES_PROTOCOL;
       >       |   ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       > make[1]: *** [../Make.common:148: gnuefi-helper.o] Error 1
       > make[1]: Leaving directory '/build/refind-0.13.2/EfiLib'
       > make: *** [Makefile:86: gnuefi] Error 2
       > builder for '/nix/store/gz3r09gr194qlvv04k840336bwjc1kg8-refind-0.13.2.drv' failed with exit code 2
```
seems to break the `refind` build
