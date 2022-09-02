From: "jcleng" <jcleng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: about iso \EFI\boot\grub.cfg
Date: Fri, 02 Sep 2022 16:11:52 +0000
Message-ID: <185543.c1235680005@nixpkgs.nixlore.dev>
In-Reply-To: <185543@nixpkgs.nixlore.dev>
References: <185543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185543#issuecomment-1235680005
X-GitHub-Login: jcleng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> cannot reproduce in qemu + [uefi bios](https://www.ubuntubuzz.com/2021/04/how-to-boot-uefi-on-qemu.html)
> 
> ```
> wget https://channels.nixos.org/nixos-22.05/latest-nixos-minimal-x86_64-linux.iso
> 
> nix-shell -p qemu OVMF.fd
> this path will be fetched (0.91 MiB download, 8.00 MiB unpacked):
>   /nix/store/ksch3xpsb8cs5x143zml99gafd8fnl26-OVMF-202202-fd
> copying path '/nix/store/ksch3xpsb8cs5x143zml99gafd8fnl26-OVMF-202202-fd' from 'https://cache.nixos.org'...
> 
> qemu-system-x86_64 -bios /nix/store/ksch3xpsb8cs5x143zml99gafd8fnl26-OVMF-202202-fd/FV/OVMF.fd -cdrom nixos-*.iso -m 512
> ```
> 
> > If I boot in uEFI mode, then can't boot.
> 
> whats your error?
> 
> > It needs to be manually modified every time.
> 
> how do you fix `grub.cfg`?

delete more code

```
set with_fonts=false
set textmode=false
# If you want to use serial for "terminal_*" commands, you need to set one up:
#   Example manual configuration:
#    → serial --unit=0 --speed=115200 --word=8 --parity=no --stop=1
# This uses the defaults, and makes the serial terminal available.
set with_serial=no
if serial; then set with_serial=yes ;fi
export with_serial
clear
set timeout=10

# This message will only be viewable when "gfxterm" is not used.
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
set gfxmode=1920x1080,1366x768,1280x720,1024x768,800x600,auto

# Fonts can be loaded?
# (This font is assumed to always be provided as a fallback by NixOS)
if loadfont ($root)/EFI/boot/unicode.pf2; then
  set with_fonts=true
fi
if [ "$textmode" != "true" -a "$with_fonts" == "true" ]; then
  # Use graphical term, it can be either with background image or a theme.
  # input is "console", while output is "gfxterm".
  # This enables "serial" input and output only when possible.
  # Otherwise the failure mode is to not even enable gfxterm.
  if test "$with_serial" == "yes"; then
    terminal_output gfxterm serial
    terminal_input  console serial
  else
    terminal_output gfxterm
    terminal_input  console
  fi
else
  # Sets colors for the non-graphical term.
  set menu_color_normal=cyan/blue
  set menu_color_highlight=white/blue
fi

# Sets theme.
set theme=($root)/EFI/boot/grub-theme/theme.txt
# Load theme fonts
loadfont ($root)/EFI/boot/grub-theme/dejavu.pf2



hiddenentry 'Text mode' --hotkey 't' {
  loadfont ($root)/EFI/boot/unicode.pf2
  set textmode=true
  terminal_output gfxterm console
}
hiddenentry 'GUI mode' --hotkey 'g' {
  loadfont ($root)/EFI/boot/grub-theme/dejavu.pf2
  set textmode=false
  terminal_output gfxterm
}


# If the parameter iso_path is set, append the findiso parameter to the kernel
# line. We need this to allow the nixos iso to be booted from grub directly.
if [ ${iso_path} ] ; then
  set isoboot="findiso=${iso_path}"
fi

#
# Menu entries
#

menuentry 'NixOS 21.11.336001.a03ae0e6d07 Installer '  --class installer {
  linux /boot/bzImage ${isoboot} init=/nix/store/ahdhqjkwwvzmc8cn620d91sdcd6qb6q9-nixos-system-nixos-21.11.336001.a03ae0e6d07/init  root=LABEL=nixos-minimal-21.11-x86_64 boot.shell_on_fail loglevel=4
  initrd /boot/initrd
}
menuentry 'NixOS 21.11.336001.a03ae0e6d07 Installer (nomodeset)'  --class nomodeset {
  linux /boot/bzImage ${isoboot} init=/nix/store/ahdhqjkwwvzmc8cn620d91sdcd6qb6q9-nixos-system-nixos-21.11.336001.a03ae0e6d07/init  root=LABEL=nixos-minimal-21.11-x86_64 boot.shell_on_fail loglevel=4 nomodeset
  initrd /boot/initrd
}
menuentry 'NixOS 21.11.336001.a03ae0e6d07 Installer (copytoram)'  --class copytoram {
  linux /boot/bzImage ${isoboot} init=/nix/store/ahdhqjkwwvzmc8cn620d91sdcd6qb6q9-nixos-system-nixos-21.11.336001.a03ae0e6d07/init  root=LABEL=nixos-minimal-21.11-x86_64 boot.shell_on_fail loglevel=4 copytoram
  initrd /boot/initrd
}
menuentry 'NixOS 21.11.336001.a03ae0e6d07 Installer (debug)'  --class debug {
  linux /boot/bzImage ${isoboot} init=/nix/store/ahdhqjkwwvzmc8cn620d91sdcd6qb6q9-nixos-system-nixos-21.11.336001.a03ae0e6d07/init  root=LABEL=nixos-minimal-21.11-x86_64 boot.shell_on_fail loglevel=4 debug
  initrd /boot/initrd
}


# Search using a "marker file"
search --set=root --file /EFI/nixos-installer-image

insmod gfxterm
insmod png
set gfxpayload=keep
set gfxmode=1920x1080,1366x768,1280x720,1024x768,800x600,auto

# Fonts can be loaded?
# (This font is assumed to always be provided as a fallback by NixOS)
if loadfont ($root)/EFI/boot/unicode.pf2; then
  set with_fonts=true
fi
if [ "$textmode" != "true" -a "$with_fonts" == "true" ]; then
  # Use graphical term, it can be either with background image or a theme.
  # input is "console", while output is "gfxterm".
  # This enables "serial" input and output only when possible.
  # Otherwise the failure mode is to not even enable gfxterm.
  if test "$with_serial" == "yes"; then
    terminal_output gfxterm serial
    terminal_input  console serial
  else
    terminal_output gfxterm
    terminal_input  console
  fi
else
  # Sets colors for the non-graphical term.
  set menu_color_normal=cyan/blue
  set menu_color_highlight=white/blue
fi


menuentry 'Shutdown' --class shutdown {
  halt
}
```
