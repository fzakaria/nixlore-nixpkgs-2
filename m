From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lower than expected battery life on NixOS
Date: Fri, 20 Jan 2023 01:45:38 +0000
Message-ID: <211345.c1397825573@nixpkgs.nixlore.dev>
In-Reply-To: <211345@nixpkgs.nixlore.dev>
References: <211345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211345#issuecomment-1397825573
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good point @collares, yes, apart from the wifi (wtf is that on usb rather than pcie???), all other USB devices show 0.

*However*, by using this, the power usage has now dropped and powertop reports I have 4+ hours of battery (not great, but better):

```nix
{
      systemd.tmpfiles.rules = map
        (e:
          "w /sys/bus/${e}/power/control - - - - auto"
        ) [
        "pci/devices/0000:00:01.0" # Renoir PCIe Dummy Host Bridge
        "pci/devices/0000:00:02.0" # Renoir PCIe Dummy Host Bridge
        "pci/devices/0000:00:14.0" # FCH SMBus Controller
        "pci/devices/0000:00:14.3" # FCH LPC bridge
        "pci/devices/0000:04:00.0" # FCH SATA Controller [AHCI mode]
        "pci/devices/0000:04:00.1/ata1" # FCH SATA Controller, port 1
        "pci/devices/0000:04:00.1/ata2" # FCH SATA Controller, port 2
        "usb/devices/1-3" # USB camera
      ];
}
```
