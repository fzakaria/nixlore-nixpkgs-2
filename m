From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules/upower: add a reload trigger if the config changes
Date: Wed, 16 Mar 2022 18:00:03 +0000
Message-ID: <164462.rc828302161@nixpkgs.nixlore.dev>
In-Reply-To: <164462.patch.b8cdd82f71b1@nixpkgs.nixlore.dev>
References: <164462@nixpkgs.nixlore.dev> <164462.patch.b8cdd82f71b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164462#discussion_r828302161
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/upower.nix b/nixos/modules/services/hardware/upower.nix
> @@ -219,21 +235,10 @@ in
> [...]
> -        TimeLow = cfg.timeLow;
> -        TimeCritical = cfg.timeCritical;
> -        TimeAction = cfg.timeAction;
> -        CriticalPowerAction = cfg.criticalPowerAction;
> -      };
> -    };
> +    # this implicitly assumes the package has a `upower.service` unit file
> +    systemd.services."upower".restartTriggers = [ configFile ];

You could avoid changing `environment.etc` and just use 
```suggestion
    systemd.services."upower".restartTriggers = [ environment.etc."UPower/UPower.conf".source ];
```

alternatively. At least I think that should work.
