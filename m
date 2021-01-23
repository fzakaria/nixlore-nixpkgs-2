From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: drm/amdgpu crashes on suspend in none+xmonad session
Date: Sat, 23 Jan 2021 21:56:27 +0000
Message-ID: <109048.c766185805@nixpkgs.nixlore.dev>
In-Reply-To: <109048@nixpkgs.nixlore.dev>
References: <109048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109048#issuecomment-766185805
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok I have a workaround. It's a terrible hack but it works. Code should be general enough for it to be useful to someone else I think.

```nix
  # Fix XHCI suspend bug
  # see: https://github.com/NixOS/nixpkgs/issues/109048
  powerManagement.powerDownCommands = ''
    ${pkgs.gnugrep}/bin/grep 'XHC.*enable' /proc/acpi/wakeup | ${pkgs.gawk}/bin/awk '{print $4}' | ${pkgs.gnused}/bin/sed -e 's/pci://g' > /sys/bus/pci/drivers/xhci_hcd/unbind
  '';

  # Wake up hack
  powerManagement.resumeCommands = ''
    ${pkgs.gnugrep}/bin/grep 'XHC.*enable' /proc/acpi/wakeup | ${pkgs.gawk}/bin/awk '{print $4}' | ${pkgs.gnused}/bin/sed -e 's/pci://g' > /sys/bus/pci/drivers/xhci_hcd/bind
  '';
```

This essentially unbinds xhci driver before going to suspend and reenables it on wake up.

I spent quite some time trying to define this using systemd `sleep.target` but did not managed to make it work. I don't even see it in `systemctl list-units --type=target --all`. Anyway powerManagement (powertop) solution works, I just wanted to avoid dependeing on it.

This also confirms that the issue is the early wakeup. There is probably still bug in drm/amd but it seems to be a race of some sort?
