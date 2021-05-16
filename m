From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] (nixos/systemd): Add Persistent for services.
Date: Sun, 16 May 2021 22:11:24 +0000
Message-ID: <123158.c841884674@nixpkgs.nixlore.dev>
In-Reply-To: <123158@nixpkgs.nixlore.dev>
References: <123158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123158#issuecomment-841884674
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`systemd.services.<name>.startAt` is self-explanatory enough so people understand it creates a timer for the service unit.

`systemd.services.<name>.persistent` feels very unintuitive to me - it's configuring the generated timer, available in `systemd.timers.<name>`.

I'd feel more comfortable if the borgbackup/… modules could just access `systemd.timers.<name>` directly (in addition to the `startAt` if they want to configure the generated timer in more detail.

In fact, that's what `nix-gc` is already doing today:
```
    systemd.services.nix-gc = {
      description = "Nix Garbage Collector";
      script = "exec ${config.nix.package.out}/bin/nix-collect-garbage ${cfg.options}";
      startAt = optional cfg.automatic cfg.dates;
    };

    systemd.timers.nix-gc = lib.mkIf cfg.automatic {
      timerConfig = {
        RandomizedDelaySec = cfg.randomizedDelaySec;
        Persistent = cfg.persistent;
      };
    };
```
