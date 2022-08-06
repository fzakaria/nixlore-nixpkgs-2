From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: smartd: notification scripts are broken
Date: Sat, 06 Aug 2022 11:21:57 +0000
Message-ID: <185095.c1207197593@nixpkgs.nixlore.dev>
In-Reply-To: <185095@nixpkgs.nixlore.dev>
References: <185095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185095#issuecomment-1207197593
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe you need `notifications.*.enable`? I use this config and do get notifications (by email at least -- the machine is now headless so I don't know about the x11 notifications):

```nix
{ config, lib, pkgs, ... }:

{
  services = {
    smartd = {
      enable = true;
      autodetect = true; # monitor all devices found on startup
      # See smartd.conf(5) man page for details about these options:
      # "-a": enable all checks
      # "-o VALUE": enable/disable automatic offline testing on device (on/off)
      # "-s REGEXP": do a short test every day at 3am and a long test every
      #              sunday at 3am.
      defaults.autodetected = "-a -o on -s (S/../.././03|L/../../7/03)";
      notifications = {
        mail.enable = true;
        x11.enable = true;
        #test = true; # send notification on service startup, for test
      };
    };
  };
}
```

And I don't have "sed: command not found" in my system log.
