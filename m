From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apparmor: fix and improve the service
Date: Sun, 23 Aug 2020 02:00:54 +0000
Message-ID: <93457.rc475158753@nixpkgs.nixlore.dev>
In-Reply-To: <93457.rc467498258@nixpkgs.nixlore.dev>
References: <93457@nixpkgs.nixlore.dev> <93457.rc467498258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93457#discussion_r475158753
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/apparmor.nix b/nixos/modules/security/apparmor.nix
> @@ -1,59 +1,190 @@
> [...]
> +      # Reloading instead of restarting enables to load new AppArmor profiles
> +      # without necessarily restarting all services which have Requires=apparmor.service
> +      # It works by:
> +      # - Adding or replacing into the kernel profiles enabled in cfg.policies
> +      #   (because AppArmor can do that without stopping the processes already confined).
> +      # - Removing from the kernel any profile whose name is not
> +      #   one of the names within the content of the profiles in cfg.policies.
> +      # - Killing the processes which are unconfined but now have a profile loaded

@8573 I've set `killUnconfinedConfinables` to `true` by default because it's how to get the running system to match the expectations declared in the NixOS configuration, and somehow "a secure way" as @cboltz put it. I've added warnings in the relase notes and the `enable` description. Also, AFAIK, when enabling AppArmor the first time, the system must be rebooted anyway to enable AppArmor in the kernel, and AFAICS the other main case that could trigger kills is in the rare situation when an AppArmor profile will be introduced/enabled for the first time into Nixpkgs.

I've also mentionned that `killUnconfinedConfinables` will unfortunately won't even work if we give names to the profiles in addition to their attachment paths because then `/sys/kernel/security/apparmor/profiles` will not expose the attachment paths and thus `aa-status` will not report processes from these paths as unconfined, and AFAICS it the same problem for attachment paths using regex, but because `aa-status` lacks support for these.

@cboltz Thanks for mentionning `aa-remove-unknown`, I've reinvented the wheel not knowing it existed ^^. Concerning my use of ˋaa-teardownˋ in `ExecStop=` I thing it's more faithful to what stopping means and is not problematic here because I'm using NixOS' `reloadIfChanged=` feature so that reconfiguring AppArmor shall only run `ExecReload=`. I'm also using ˋaa-teardownˋ in `ExecStart=` as a precaution because I want to be sure that only what is declared in the NixOS configuration is actually loaded into the kernel, I've had bad surprises in the previous AppArmor service with profiles lingering in the kernel and still active in addition to the profiles I wanted (in that case it happenned because `apparmor_parser --remove` had failed because of a missing included file, now this precise case should no longer happen but since the `ExecStart=` is normally only run at boot and only `ExecReload=` after, I prefer to be sure and remove all profiles upfront). So as I see it, a NixOS user should never have to run `systemd start/stop/restart apparmor`, and `nixos-rebuild` shall only run `systemd reload apparmor`.
