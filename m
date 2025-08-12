From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building a NixOS system with the linux_rpi* kernels fails with `Module ... not found in directory`
Date: Tue, 12 Aug 2025 08:26:23 +0000
Message-ID: <154163.c3178279366@nixpkgs.nixlore.dev>
In-Reply-To: <154163@nixpkgs.nixlore.dev>
References: <154163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154163#issuecomment-3178279366
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also worth mentioning is a [workaround that was posted on discourse](https://discourse.nixos.org/t/nixos-on-raspberry-pi-zero-w/38018/36):

```nix
  kernelPatches = [
    {
      name = "disable-broken-div64";
      patch = null;
      extraStructuredConfig = with lib.kernel; {
        # pwm-rp1
        PWM_RP1 = no;
        # i2c-designware-core
        I2C_DESIGNWARE_CORE = no;
        I2C_DESIGNWARE_SLAVE = no;
        I2C_DESIGNWARE_PLATFORM = no;
        I2C_DESIGNWARE_PCI = no;
        # rp1-cfe  Raspberry Pi PiSP Camera Front End
        VIDEO_RP1_CFE = no;
      };
    }
  ];
```

If you are able to not use i2c, this should be working.
