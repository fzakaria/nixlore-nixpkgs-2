From: "eljojo" <eljojo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 3B is missing wlan0 interface
Date: Tue, 20 Jan 2026 17:54:12 +0000
Message-ID: <115652.c3774201632@nixpkgs.nixlore.dev>
In-Reply-To: <115652@nixpkgs.nixlore.dev>
References: <115652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115652#issuecomment-3774201632
X-GitHub-Login: eljojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi everyone, reporting from 2026 on this issue.
I just tried vanilla NixOS 25.11, a [self-built sd-image](https://nixos.wiki/wiki/NixOS_on_ARM#Build_your_own_image_natively) worked straight out of the box on a Raspberry pi 3B+.

Working settings:

```nix
{
  networking = {
    interfaces.wlan0.useDHCP = true;
    wireless = {
      enable = true;
      secretsFile = config.age.secrets.wifi-password.path;
      networks."home" = {
        ssid = "my-network";
        pskRaw = "ext:psk_home";
      };
    };

    useDHCP = false;
    usePredictableInterfaceNames = false;
  };

  boot.kernelPackages = pkgs.linuxPackages_latest;
  hardware.enableRedistributableFirmware = true;
}
```

survives reboots and auto-connects without issues
