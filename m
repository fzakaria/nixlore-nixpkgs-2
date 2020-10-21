From: "andreisergiu98" <andreisergiu98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Steam doesn't detect Xbox controllers when already running
Date: Wed, 21 Oct 2020 20:19:16 +0000
Message-ID: <101281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101281
X-GitHub-Login: andreisergiu98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I'm trying to get Steam big picture to work with [xow](https://github.com/medusalix/xow), xbox wireless adapter and a couple of xbox controllers. But if Steam is already running and I turn on my controllers, they successfully connect to the dongle, but steam doesn't detect them. If i first turn on the controllers, and then i start Steam, it recognizes them and they work fine.

xow:
```
  boot.kernelModules = [ "uinput" ];
  environment.systemPackages = [ pkgs.xow ];
  services.udev.packages = [ pkgs.xow ];
  
  systemd.services."xow" = {
    enable = true;
    description = "Xbox One Wireless Dongle Driver";
    wantedBy = [ "multi-user.target" ];
    serviceConfig = {
      Type="idle";
      ExecStart="${pkgs.xow}/bin/xow";
      DynamicUser = true;
      Restart="on-success";
    };
  };
```
I couldn't use the service file provided by the package because it would never start. I read somewhere that systemd is picky with symlinks, so i defined it myself, now it's starting fine. I also had to blacklist `mt76x2u` else xow would crash.

Steam:
```
  hardware.opengl = {
    enable = true;
    driSupport32Bit = true;
    extraPackages32 = with pkgs.pkgsi686Linux; [ libva ];
  };

  nixpkgs.config.allowBroken = true;
  hardware.steam-hardware.enable = true;
  hardware.pulseaudio.support32Bit = config.hardware.pulseaudio.enable;
  environment.systemPackages = with pkgs; [ 
    unstable.steam
  ];
```

**To Reproduce**
Steps to reproduce the behavior:
1. Make sure xow is running fine
2. Start Steam
2. Turn on steam controllers
3. Try to see if they work (they dont)

**Additional context**
I think xow is working fine. I tried the latest version (0.5) and the last commit, importing udev rules from the package and adding them to services.udev.extraRules. 
```
Oct 21 21:37:16 olaphis systemd[1]: Started Xbox One Wireless Dongle Driver.
Oct 21 21:37:21 olaphis xow[775]: 2020-10-21 21:37:21 INFO  - xow 0.5 ©Severin v. W.
Oct 21 21:37:21 olaphis xow[775]: 2020-10-21 21:37:21 INFO  - Waiting for device...
Oct 21 21:37:22 olaphis xow[775]: 2020-10-21 21:37:22 INFO  - Wireless address: 62:45:bd:03:0e:49
Oct 21 21:37:22 olaphis xow[775]: 2020-10-21 21:37:22 INFO  - Dongle initialized
Oct 21 21:37:53 olaphis xow[775]: 2020-10-21 21:37:53 INFO  - Controller '1' connected
Oct 21 21:37:53 olaphis xow[775]: 2020-10-21 21:37:53 INFO  - Device announced, product id: 02dd
Oct 21 21:37:53 olaphis xow[775]: 2020-10-21 21:37:53 INFO  - Serial number: 03980059953545
Oct 21 21:37:55 olaphis xow[775]: 2020-10-21 21:37:55 INFO  - Battery level: 2
```

I also tried adding my user to the `input` group.
It doesn't matter if steam is running in big picture or not, i also tried steam native, still not working.

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.70, NixOS, 20.03.3129.d3784204ba1 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(root): `"nixos-20.03.3129.d3784204ba1, nixos-unstable-21.03pre246543.24c9b05ac53"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Edit:
Steam won't detect controllers even when using the wire. And also i tested the controllers with `jstest` and `evtest` and they work as expected. So i'm pretty sure the issue must be with steam.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/101281
