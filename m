From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinc: Add `notify` option to make the systemd service of type "notify"
Date: Mon, 01 Nov 2021 17:00:19 +0000
Message-ID: <144118.rc740375039@nixpkgs.nixlore.dev>
In-Reply-To: <144118.rc740303104@nixpkgs.nixlore.dev>
References: <144118@nixpkgs.nixlore.dev> <144118.rc740303104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144118#discussion_r740375039
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tinc.nix b/nixos/modules/services/networking/tinc.nix
> @@ -375,7 +385,9 @@ in
>          path = [ data.package ];
>          restartTriggers = [ config.environment.etc."tinc/${network}/tinc.conf".source ];
>          serviceConfig = {
> -          Type = "simple";
> +          Type = if data.notify then "notify" else "simple";
> +          NotifyAccess = "all";
> +          PIDFile = "/run/tinc.${network}.pid";

No opinion on where it _should_ be, I am just configuring it to be the same as the existing `--pidfile /run/tinc.${network}.pid` in the `ExecStart` line further down.

But you're right, according to current https://www.freedesktop.org/software/systemd/man/systemd.service.html it shouldn't be needed:

For `Type=forking` only:

> recommended to also use the PIDFile= option, so that systemd can reliably identify the main process of the service

and

> Note that PID files should be avoided in modern projects. Use `Type=notify` or `Type=simple` where possible, which does not require use of PID files to determine the main process of a service and avoids needless forking.

So it seems to be unnecssary.
