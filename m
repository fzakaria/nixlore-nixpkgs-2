From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE "Switch User" menu item and lock screen button no longer present after systemd 246 update
Date: Sat, 19 Sep 2020 02:44:25 +0000
Message-ID: <98141.c695153649@nixpkgs.nixlore.dev>
In-Reply-To: <98141@nixpkgs.nixlore.dev>
References: <98141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98141#issuecomment-695153649
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed, this does affect `channels/nixos-20.09` @ 3b8ddb2f1ee6f4c0794fb6dfbd273c3599492b76.

I'm using this with nixops to test, FWIW:

```
{

  vm = { config, pkgs, ... }:

  {
    deployment = {
      targetEnv = "virtualbox";
      virtualbox.memorySize = 1024;
    };

    services.xserver = {
      enable = true;

      desktopManager.plasma5.enable = true;

      #provide both us-qwerty and us-dvorak
      #using crufty parallel-list syntax
      layout = "us,us";
      #qwerty default, dvorak second
      xkbVariant = ",dvorak";
    };

    console = {
      keyMap = "dvorak";
    };

    time.timeZone = "America/New_York";

    users.users = {
      root = {
        initialPassword = "root";
      };

      matt = {
        initialPassword = "matt";
        isNormalUser = true;
      };

      isaac = {
        initialPassword = "isaac";
        isNormalUser = true;
      };
    };
  };
}
```
