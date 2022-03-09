From: "pschyska" <pschyska@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS on Raspberry Pi 4 Model B | bluetoothctl issue: No default controller available
Date: Wed, 09 Mar 2022 21:06:25 +0000
Message-ID: <123725.c1063370870@nixpkgs.nixlore.dev>
In-Reply-To: <123725@nixpkgs.nixlore.dev>
References: <123725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123725#issuecomment-1063370870
X-GitHub-Login: pschyska
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed that `console=ttyAMA0,115200n8` in my kernel commandline (via sd-image.nix) breaks bluetooth. I had a number of dmesg lines about hc0, e.g. `hci0 command 0x0c03 tx timeout`. Removing the ttyAMA0 entry made bluetooth work with something like
```nix
{
  imports = [  (modulesPath + "/installer/sd-card/sd-image-aarch64.nix") ];
  hardware = {
    bluetooth = {
      package = pkgs.bluez;
      enable = true;
      powerOnBoot = false;
    };
  };
}
```

nixpkgs@ 35db2e60df598e3d5c88adab65f70b91f6645b45,
`linuxPackages_latest.kernel.version` = 5.16.12

I edited the kernel command line in extlinux.conf by hand for now, nixified it would probably look like this:
```nix
{
  # via sd-image: boot.kernelParams = ["console=ttyS0,115200n8" "console=ttyAMA0,115200n8" "console=tty0"];
  boot.kernelParams = lib.mkForce ["console=ttyS0,115200n8" "console=tty0"];
}
```
