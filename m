From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't mount iphone
Date: Wed, 29 Dec 2021 15:16:58 +0000
Message-ID: <152592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152592
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I'm trying to mount the Iphone of a friend on NixOs, but I can't manage to do it. I tried to follow the wiki instructions, and also to install ifuse, but nothing mounts in Dolphin or nautilus, and `ifuse` does not find the device:



### Steps To Reproduce
Steps to reproduce the behavior. First, add in your configuration:
```
{ config, pkgs, lib, ... }:
{
  # Read iphones (see also ifuse?) https://nixos.wiki/wiki/IOS
  services.usbmuxd.enable = true;
  environment.systemPackages = with pkgs; [
    ifuse # I tried to add that
    libimobiledevice
  ];
}
```

Then, dolphin shows nothing in the left pannel, and ifuse gives this error:
```
$ mkdir /tmp/iphone/
$ sudo ifuse /tmp/iphone/
ERROR: No device found!
Is the device properly connected?
If it is make sure that your user has permissions to access the raw USB device.
If you're still having issues try unplugging the device and reconnecting it.
```

The very first time I plugged the phone I needed to type a password on the Iphone to allow the computer to access it, but then nothing happened.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/152592
