From: "jacob-swanson" <jacob-swanson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: klipper-firmware not working due to missing board-link directory
Date: Tue, 04 Jul 2023 14:18:09 +0000
Message-ID: <241413.c1620331923@nixpkgs.nixlore.dev>
In-Reply-To: <241413@nixpkgs.nixlore.dev>
References: <241413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241413#issuecomment-1620331923
X-GitHub-Login: jacob-swanson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the help.

1. I reverted #230252, and the `klipper-flash-mcu` command now works... as intended.
2. Yep, I can confirm that flashing a SKR Mini E3 V3 doesn't work using this method.

I tried just adding the `board-link` file by adding `cp out/board-link $out/ || true`, but then it fails to find `autoconf.h`.
```console
[root@voron-v0:~]# klipper-flash-mcu 
make: Entering directory '/nix/store/xc0cg69yq7r6kj2azwpnnqkqg0g3i0i9-source'
  Building /nix/store/iw9axna5z7bclzwrgm3nx5b4gac8zmzl-klipper-firmware-mcu-unstable-2023-04-24/autoconf.h
Traceback (most recent call last):
  File "/nix/store/xc0cg69yq7r6kj2azwpnnqkqg0g3i0i9-source/lib/kconfiglib/genconfig.py", line 154, in <module>
    main()
  File "/nix/store/xc0cg69yq7r6kj2azwpnnqkqg0g3i0i9-source/lib/kconfiglib/genconfig.py", line 117, in main
    kconf.write_autoconf()
  File "/nix/store/xc0cg69yq7r6kj2azwpnnqkqg0g3i0i9-source/lib/kconfiglib/kconfiglib.py", line 1456, in write_autoconf
    if self._write_if_changed(filename, self._autoconf_contents(header)):
  File "/nix/store/xc0cg69yq7r6kj2azwpnnqkqg0g3i0i9-source/lib/kconfiglib/kconfiglib.py", line 2280, in _write_if_changed
    with self._open(filename, "w") as f:
  File "/nix/store/xc0cg69yq7r6kj2azwpnnqkqg0g3i0i9-source/lib/kconfiglib/kconfiglib.py", line 3927, in _open
    open(filename, mode, encoding=self._encoding)
OSError: [Errno 30] Read-only file system: '/nix/store/iw9axna5z7bclzwrgm3nx5b4gac8zmzl-klipper-firmware-mcu-unstable-2023-04-24/autoconf.h'
make: *** [Makefile:110: /nix/store/iw9axna5z7bclzwrgm3nx5b4gac8zmzl-klipper-firmware-mcu-unstable-2023-04-24/autoconf.h] Error 1
make: Leaving directory '/nix/store/xc0cg69yq7r6kj2azwpnnqkqg0g3i0i9-source'
```
Then with, the `cp -r out/* $out`, it just fails to flash:
```console
[root@voron-v0:~]# klipper-flash-mcu 
make: Entering directory '/nix/store/xc0cg69yq7r6kj2azwpnnqkqg0g3i0i9-source'
  Flashing /nix/store/d80bn2hdnpk2z9a4xvb4cmxwqcg6fs5w-klipper-firmware-mcu-unstable-2023-04-24/klipper.bin to /dev/serial/by-id/usb-Klipper_stm32g0b1xx_06002E001950425938323120-if00 via stm32flash
stm32flash 0.7

http://stm32flash.sourceforge.net/

Using Parser : Raw BINARY
Size         : 29920
Interface serial_posix: 57600 8E1
Failed to init device.

make: *** [src/stm32/Makefile:110: serialflash] Error 1
make: Leaving directory '/nix/store/xc0cg69yq7r6kj2azwpnnqkqg0g3i0i9-source'
```
