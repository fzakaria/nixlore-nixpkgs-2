From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 5 support
Date: Thu, 17 Jul 2025 13:52:39 +0000
Message-ID: <260754.c3084168686@nixpkgs.nixlore.dev>
In-Reply-To: <260754@nixpkgs.nixlore.dev>
References: <260754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260754#issuecomment-3084168686
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@senpro-ingwersenk I've been using https://github.com/nvmd/nixos-raspberrypi with great success so far (with ethernet), and is, as far as I know, the only non-deprecated project supporting NixOs (e.g. edk2 is deprecated https://github.com/worproject/rpi5-uefi). 

The installation is fairly straight forward (make sure to configure the cache and add your user as a trusted user in your system configuration for instance), you just need to understand that 2 drives are needed: the SD card containing the final system + a USB drive (needed since the SD card will be formatted by the installer and kexec is not working for now as far as I know) where you burn the installer for instance via:
```
$ nix build github:nvmd/nixos-raspberrypi#installerImages.rpi5
```
In my case since I had no screen, I first cloned the above flake and modified it to add my own ssh key in the configuration so that I could just ssh to it (connection was done via ethernet).

The second step is to build the configuration for your system, you can either refer to the official documentation in https://github.com/nvmd/nixos-raspberrypi or to the wiki https://wiki.nixos.org/wiki/NixOS_on_ARM/Raspberry_Pi_5
