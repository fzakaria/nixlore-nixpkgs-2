From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules/upower: add a reload trigger if the config changes
Date: Tue, 19 Apr 2022 16:01:19 +0000
Message-ID: <164462.rc853243233@nixpkgs.nixlore.dev>
In-Reply-To: <164462.rc828300999@nixpkgs.nixlore.dev>
References: <164462@nixpkgs.nixlore.dev> <164462.rc828300999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164462#discussion_r853243233
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/upower.nix b/nixos/modules/services/hardware/upower.nix
> @@ -219,21 +235,10 @@ in
> [...]
> -        TimeAction = cfg.timeAction;
> -        CriticalPowerAction = cfg.criticalPowerAction;
> -      };
> -    };
> +    # this implicitly assumes the package has a `upower.service` unit file
> +    systemd.services."upower".restartTriggers = [ configFile ];
> +
> +    environment.etc."UPower/UPower.conf".text = configFile;

`generatiors.toINI` produces a string though…
