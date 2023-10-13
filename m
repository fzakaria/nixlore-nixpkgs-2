From: "Vbitz" <Vbitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Selecting a item in the ISO boot menu immediately dumps back to EFI setup or boot menu on GPD MicroPC
Date: Fri, 13 Oct 2023 15:10:52 +0000
Message-ID: <260904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260904
X-GitHub-Login: Vbitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Selecting a item in the ISO boot menu immediately dumps back to EFI setup or boot menu (depending on what's been selected).

### Steps To Reproduce
Steps to reproduce the behavior:
1. Create `nixos-minimal` image using instructions at https://nix.dev/tutorials/nixos/building-bootable-iso-image (using `master` instead of the commit hash).
2. Copy image to USB Drive.
3. Boot on GPD MicroPC.

### Expected behavior
I expect selecting a menu item in the graphical menu to boot the item.

### Additional context
This only affects the graphical grub menu. The textmode menu works fine.

### Notify maintainers

@samueldr @raitobezarius

### Output from `sudo dmidecode`

```
Handle 0x0000, DMI type 0, 26 bytes
BIOS Information
        Vendor: American Megatrends Inc.
        Version: 4.18
        Release Date: 06/01/2020
        Address: 0xF0000
        Runtime Size: 64 kB
        ROM Size: 4928 kB
        Characteristics:
                PCI is supported
                BIOS is upgradeable
                BIOS shadowing is allowed
                Boot from CD is supported
                Selectable boot is supported
                BIOS ROM is socketed
                EDD is supported
                5.25"/1.2 MB floppy services are supported (int 13h)
                3.5"/720 kB floppy services are supported (int 13h)
                3.5"/2.88 MB floppy services are supported (int 13h)
                Print screen service is supported (int 5h)
                Serial services are supported (int 14h)
                Printer services are supported (int 17h)
                ACPI is supported
                USB legacy is supported
                BIOS boot specification is supported
                Targeted content distribution is supported
                UEFI is supported
        BIOS Revision: 5.13
        Firmware Revision: 4.8

Handle 0x0001, DMI type 1, 27 bytes
System Information
        Manufacturer: GPD
        Product Name: MicroPC
        Version: Default string
        Serial Number: Default string
        UUID: 03000200-0400-0500-0006-000700080009
        Wake-up Type: Power Switch
        SKU Number: Default string
        Family: Default string

Handle 0x0002, DMI type 2, 15 bytes
Base Board Information
        Manufacturer: GPD
        Product Name: MicroPC
        Version: Default string
        Serial Number: Default string
        Asset Tag: Default string
        Features:
                Board is a hosting board
                Board is replaceable
        Location In Chassis: Default string
        Chassis Handle: 0x0003
        Type: Motherboard
        Contained Object Handles: 0
```

### `grub.cfg` Changes

```
set textmode=false
set timeout=10

clear
# This message will only be viewable on the default (UEFI) console.
echo ""
echo "Loading graphical boot menu..."
echo ""
echo "Press 't' to use the text boot menu on this console..."
echo ""

#
# Menu configuration
#

# Search using a "marker file"
search --set=root --file /EFI/nixos-installer-image

insmod gfxterm
insmod png
set gfxpayload=keep
set gfxmode=720x1280x32

#if [ "$textmode" == "false" ]; then
#  terminal_output gfxterm
#  terminal_input  console
#else
  terminal_output console
  terminal_input  console
  # Sets colors for console term.
  set menu_color_normal=cyan/blue
  set menu_color_highlight=white/blue
#fi

# Sets theme.
#set theme=($root)/EFI/boot/grub-theme/theme.txt
# Load theme fonts
#loadfont ($root)/EFI/boot/grub-theme/dejavu.pf2



#hiddenentry 'Text mode' --hotkey 't' {
  loadfont ($root)/EFI/boot/unicode.pf2
  set textmode=true
  terminal_output console
#}
#hiddenentry 'GUI mode' --hotkey 'g' {
#  loadfont ($root)/EFI/boot/grub-theme/dejavu.pf2
#  set textmode=false
#  terminal_output gfxterm
#}
```

### `grub.cfg` Menu entry (unmodified)

```
menuentry 'NixOS 23.11pre-git Installer '  --class installer {
  # Fallback to UEFI console for boot, efifb sometimes has difficulties.
  terminal_output console

  linux /boot/bzImage ${isoboot} init=/nix/store/j5nw8slgw8k6k6rh8yqzax935d64mywx-nixos-system-nixos-23.11pre-git/init  root=LABEL=nixos-minimal-23.11-x86_64 boot.shell_on_fail loglevel=4
  initrd /boot/initrd
}
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/260904
