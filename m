From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] swraid/mdcheck: add mdcheck timer for swraid device scrub
Date: Tue, 13 Dec 2022 22:17:10 +0000
Message-ID: <204713.rc1047808066@nixpkgs.nixlore.dev>
In-Reply-To: <204713.rc1047411061@nixpkgs.nixlore.dev>
References: <204713@nixpkgs.nixlore.dev> <204713.rc1047411061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204713#discussion_r1047808066
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/mdcheck.nix b/nixos/modules/services/hardware/mdcheck.nix
> @@ -0,0 +1,62 @@
> [...]
> +    '');
> +
> +    checkStart = mkOption {
> +      type = types.str;
> +      default = "Sun *-*-1..7 1:00:00";
> +      description = lib.mdDoc ''
> +        systemd OnCalendar expression for when to start an mdcheck operation.
> +        The default is to begin on the first Sunday of every month at 1am.

The doc to link to would be the `CALENDAR EVENTS` section of `systemd.time(7)`.

A random delay can be accomplished with `RandomizedDelaySec`, but anyway, I think for consistency's sake, we should probably have this implemented equivalently to the `services.zfs.autoScrub`, which defaults to `Sun, 02:00` and no random delay. (Though I've just noticed that `services.btrfs.autoScrub` has a *different* default of `monthly`, which I find disappointing).
