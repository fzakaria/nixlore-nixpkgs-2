From: "JamesAtIntegratnIO" <JamesAtIntegratnIO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.borgmatic.enable does not enable borgmatic.timer
Date: Fri, 14 Apr 2023 03:32:44 +0000
Message-ID: <206928.c1507879383@nixpkgs.nixlore.dev>
In-Reply-To: <206928@nixpkgs.nixlore.dev>
References: <206928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206928#issuecomment-1507879383
X-GitHub-Login: JamesAtIntegratnIO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ended up getting it working. I setup my borgmatic config like so:
```nix
{
  pkgs,
  config,
  ...
}: {
  services.borgmatic = {
    enable = true;
    settings = {
      # omitted
    };
  };
  systemd.timers.borgmatic = {
    enable = true;
    wantedBy = ["timers.target"];
    timerConfig = {
      Unit = "borgmatic.service";
      OnCalendar = "daily";
      Persistent = true;
      RandomizedDelaySec = "3h";
    };
  };
}
```
This creates the `overrides.conf` as @raindev mentions. But I load the `borgmatic.service` as the `Unit` to populate the `Triggers`. The sample that is loaded as the timer doesn't actually include this bit. Wiki explains how to do this here: https://nixos.wiki/wiki/Systemd/Timers

In the end I get a running timer 
```shell
 ╰─λ systemctl status borgmatic.timer       
● borgmatic.timer - Run borgmatic backup
     Loaded: loaded (/etc/systemd/system/borgmatic.timer; enabled; preset: enabled)
    Drop-In: /nix/store/bhjgfxd5bj9xdv522nnm6s7xwfg2zn41-system-units/borgmatic.timer.d
             └─overrides.conf
     Active: active (waiting) since Thu 2023-04-13 21:22:15 MDT; 9min ago
      Until: Thu 2023-04-13 21:22:15 MDT; 9min ago
    Trigger: Fri 2023-04-14 01:25:06 MDT; 3h 53min left
   Triggers: ● borgmatic.service
```

Edit:

In hindsight, you could probably just add the `Unit = "borgmatic.service";` line to the `timerConfig = {};` and be done. That is all the sample that is leveraged by the module is missing so that's the only override you should really need.
