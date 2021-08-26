From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [staging] gnu-efi: 3.0.11 -> 3.0.13 bump broke systemd build
Date: Thu, 26 Aug 2021 07:57:50 +0000
Message-ID: <135758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135758
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Current `nixpkgs/staging` branch fails `systemd` build as:

```
nixpkgs/staging $ nix-build -A systemd
...
FAILED: src/boot/efi/console.c.o
gcc -c ../src/boot/efi/console.c -o src/boot/efi/console.c.o -Wall -Wextra -std=gnu90 -nostdinc -fpic -fshort-wchar -ffreestanding -fno-strict-aliasing -fno-stack-protector -Wsign-compare -Wno-missing-field-initializers -isystem /nix/store/86dkmq5zwjhlzdpcl0wm5ld2hhw05ji3-gnu-efi-3.0.13/include/efi -isystem /nix/store/86dkmq5zwjhlzdpcl0wm5ld2hhw05ji3-gnu-efi-3.0.13/include/efi/x86_64 -include src/boot/efi/efi_config.h -include version.h -mno-red-zone -mno-sse -mno-mmx -DEFI_FUNCTION_WRAPPER -DGNU_EFI_USE_MS_ABI -O2
../src/boot/efi/console.c:12: warning: "EFI_SIMPLE_TEXT_INPUT_EX_PROTOCOL_GUID" redefined
   12 | #define EFI_SIMPLE_TEXT_INPUT_EX_PROTOCOL_GUID \
      |
In file included from /nix/store/86dkmq5zwjhlzdpcl0wm5ld2hhw05ji3-gnu-efi-3.0.13/include/efi/efi.h:63,
                 from ../src/boot/efi/console.c:3:
/nix/store/86dkmq5zwjhlzdpcl0wm5ld2hhw05ji3-gnu-efi-3.0.13/include/efi/eficonex.h:22: note: this is the location of the previous definition
   22 | #define EFI_SIMPLE_TEXT_INPUT_EX_PROTOCOL_GUID \
      |
../src/boot/efi/console.c:27:3: error: conflicting types for ‘EFI_KEY_STATE’
   27 | } EFI_KEY_STATE;
      |   ^~~~~~~~~~~~~
In file included from /nix/store/86dkmq5zwjhlzdpcl0wm5ld2hhw05ji3-gnu-efi-3.0.13/include/efi/efi.h:63,
                 from ../src/boot/efi/console.c:3:
/nix/store/86dkmq5zwjhlzdpcl0wm5ld2hhw05ji3-gnu-efi-3.0.13/include/efi/eficonex.h:32:3: note: previous declaration of ‘EFI_KEY_STATE’ was here
   32 | } EFI_KEY_STATE;
      |   ^~~~~~~~~~~~~
../src/boot/efi/console.c:32:3: error: conflicting types for ‘EFI_KEY_DATA’
   32 | } EFI_KEY_DATA;
      |   ^~~~~~~~~~~~
```

Started happening after commit 8cb4bf629d93c3 `gnu-efi: 3.0.11 -> 3.0.13`

/cc gnu-efi: @maxeaubrey 
/cc systemd: @andir @edolstra @flokli @Kloenk 

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m" 2>/dev/null
 - system: `"x86_64-linux"`
 - host os: `Linux 5.14.0-rc6-00225-g9ff50bf2f2ff, Gentoo, noversion`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.15`
 - channels(testie): `"nixpkgs-21.11pre311289.503209808cd"`
 - channels(slyfox): `"nixpkgs-21.11pre310832.fac5049cd90"`
 - nixpkgs: `/home/slyfox/.nix-defexpr/channels/nixpkgs`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: gnu-efi systemd
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/135758
