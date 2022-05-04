From: "hexop" <hexop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi4: GPIO Access and Hardware Revision Missing
Date: Wed, 04 May 2022 14:12:28 +0000
Message-ID: <122993.c1117363866@nixpkgs.nixlore.dev>
In-Reply-To: <122993@nixpkgs.nixlore.dev>
References: <122993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122993#issuecomment-1117363866
X-GitHub-Login: hexop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just realized that the dtoverlay doesn't seem to be executed on boot, if I run the following commands:

```bash
modprobe pwm_bcm2835
dtoverlay -d "/boot/nixos/4mamyanz1hlc4wz3c427qjh6rabngwvj-linux-5.10.17-1.20210303-dtbs/overlays/" pwm-2chan,pin=12,func=4,pin2=13,func2=
```

I can find the pwm timers at /sys/class/pwm 

EDIT:

I was able to load the PWM timers by adding the modules to kernelModules:

```nix
  boot.kernelModules = [ "pwm_bcm2835" "w1-gpio" ];
```

And running the dtoverlay commands using a systemd service, if anyone is interested in my config you can find it [here](https://git.coolneng.duckdns.org/coolneng/zion/commit/fb19003d0bab63dc0a049fe78ec7967fcbff30cd)
