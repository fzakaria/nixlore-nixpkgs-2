From: "leetNightshade" <leetNightshade@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi4: GPIO Access and Hardware Revision Missing
Date: Tue, 10 May 2022 20:14:58 +0000
Message-ID: <122993.c1122818478@nixpkgs.nixlore.dev>
In-Reply-To: <122993@nixpkgs.nixlore.dev>
References: <122993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122993#issuecomment-1122818478
X-GitHub-Login: leetNightshade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hexop
> And running the dtoverlay commands using a systemd service, if anyone is interested in my config you can find it [here](https://git.coolneng.duckdns.org/coolneng/zion/commit/fb19003d0bab63dc0a049fe78ec7967fcbff30cd)

How do you get yours to work? Mine complains about `device-tree_rpi` in:
```
    overlays = [
      {
        name = "pwm-2chan";
        dtboFile = "${device-tree_rpi.overlays}/pwm-2chan.dtbo";
      }
      {
        name = "w1-gpio";
        dtboFile = "${device-tree_rpi.overlays}/w1-gpio.dtbo";
      }
    ];
```

Errors with:
```
unpacking channels...
error: undefined variable 'device-tree_rpi' at /etc/nixos/configuration.nix:67:25
(use '--show-trace' to show detailed location information)
building Nix...
error: undefined variable 'device-tree_rpi' at /etc/nixos/configuration.nix:67:25
(use '--show-trace' to show detailed location information)
building the system configuration...
error: undefined variable 'device-tree_rpi' at /etc/nixos/configuration.nix:67:25
(use '--show-trace' to show detailed location information)
```
