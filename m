From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/auto-upgrade: add persistent option
Date: Wed, 30 Dec 2020 15:30:46 +0000
Message-ID: <107957.rc550233264@nixpkgs.nixlore.dev>
In-Reply-To: <107957.rc550178562@nixpkgs.nixlore.dev>
References: <107957@nixpkgs.nixlore.dev> <107957.rc550178562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107957#discussion_r550233264
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/auto-upgrade.nix b/nixos/modules/tasks/auto-upgrade.nix
> @@ -63,13 +63,16 @@ in {
>        };
>  
>        dates = mkOption {
> -        default = "04:40";
>          type = types.str;
> +        default = "daily";

I think the manpage give us the answer:


> Persistent=
> 
> Takes a boolean argument. If true, the time when the service unit was last triggered is stored on disk. **When the timer is activated, the service unit is triggered immediately if it would have been triggered at least once during the time when the timer was inactive.** Such triggering is nonetheless subject to the delay imposed by RandomizedDelaySec=. This is useful to catch up on missed runs of the service when the system was powered down. Note that this setting only has an effect on timers configured with OnCalendar=. Defaults to false.
> 
> Use systemctl clean --what=state … on the timer unit to remove the timestamp file maintained by this option from disk. In particular, use this command before uninstalling a timer unit. See systemctl(1) for details.
