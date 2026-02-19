From: "deadbaed" <deadbaed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd initrd decryption prompt times out after 90 seconds
Date: Thu, 19 Feb 2026 21:55:33 +0000
Message-ID: <250003.c3930350373@nixpkgs.nixlore.dev>
In-Reply-To: <250003@nixpkgs.nixlore.dev>
References: <250003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250003#issuecomment-3930350373
X-GitHub-Login: deadbaed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm on NixOS 25.11 stable with a btrfs partition over LVM with LUKS, using systemd-boot. I ran into the 90 seconds timeout (which is not ideal when unlocking the system over ssh), I tried some things, and I got it working with this config:

```nix
{ config, lib, pkgs, ... }:
{
  boot.kernelParams = [
    # allow more retries
    "rd.luks.options=tries=5"
  ];

  boot.initrd.systemd.settings.Manager = {
    # remove default 90 seconds timeout
    DefaultDeviceTimeoutSec = "infinity";
  };
}
```

My first attempt had `rd.luks.options=timeout=0 rootflags=x-systemd.device-timeout=0` in the boot params found on the Arch wiki, but that did not change anything.

Only when I stumbled onto this issue and found the `boot.initrd.systemd.settings.Manager` option that that the timeout got removed.

The `rd.luks.options=tries=5` is not related to the timeout, but prevents from having to physically reboot the system when I fat finger while entering the LUKS passphrase.
