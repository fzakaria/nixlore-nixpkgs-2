From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xscreensaver 6.00 no longer shows the "New Login" button
Date: Sat, 18 Sep 2021 23:13:18 +0000
Message-ID: <125420.c922386967@nixpkgs.nixlore.dev>
In-Reply-To: <125420@nixpkgs.nixlore.dev>
References: <125420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125420#issuecomment-922386967
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got tired of this issue and switched to light-locker (https://github.com/the-cavalry/light-locker) and it's so much nicer. No faf, not even a password screen, it reuses nicely the lightdm login screen (that had become inaccessible due to xscreensaver bug) for ALL password inputs.

NixOS setup can look something like this:

```nix
{ config, pkgs, ... }:

{
  services = {
    xserver = {
      displayManager = {
        lightdm.enable = true;
        sessionCommands = ''
          ${pkgs.xorg.xset}/bin/xset s 300 300
          ${pkgs.xorg.xset}/bin/xset s noexpose
          ${pkgs.lightlocker}/bin/light-locker --lock-on-suspend --lock-on-lid --lock-after-screensaver=30 &
        '';
      };
    };
  };

  environment.systemPackages = with pkgs; [ lightlocker ];
}
```

Then configure your WM to invoke `light-locker-command --lock` on the appropriate short cut and your movie players can call `light-locker-command --poke` periodically.
