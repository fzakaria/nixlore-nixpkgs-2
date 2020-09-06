From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wake-On-Lan won't work, after poweroff
Date: Sun, 06 Sep 2020 10:32:09 +0000
Message-ID: <91352.c687751172@nixpkgs.nixlore.dev>
In-Reply-To: <91352@nixpkgs.nixlore.dev>
References: <91352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91352#issuecomment-687751172
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi there. I've stumbled into this as well, would appreciate if wol works after a poweroff too ;)

After some digging it looks like the issue is that the service relies on `config.powerManagement.powerDownCommands` which states the following:
```
            Commands executed when the machine powers down.  That is,
            they're executed both when the system shuts down and when
            it goes to suspend or hibernation.
```

Except it only defines a pre-sleep service which doesn't get executed on shutdown.


Considering power failures & other unexpected shutdowns I would feel more confident if the wol bit was to be set as early as possible at boot time, so powerUpCommand would have made more sense to me, but even that is currently broken & only works for post-resume :/

So I guess we should fix `nixos/modules/config/power-management.nix` first anyway; looking at the history I don't think it ever worked maybe something used to pull sleep.target pre/post at boot/poweroff times before?
There are plenty of ways of doing that but I'm not sure what would be preferred. Pulling post-resume.target at boot time might have surprising side effects, so defining new powerupcommands.service / powerdowncommands.service might be best?

Thanks!
