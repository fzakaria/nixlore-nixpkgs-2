From: "ctheune" <ctheune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Provide NixOS module option to enable the paperless exporter.
Date: Sun, 09 Jul 2023 10:26:07 +0000
Message-ID: <242084.rc1257455395@nixpkgs.nixlore.dev>
In-Reply-To: <242084.rc1256027640@nixpkgs.nixlore.dev>
References: <242084@nixpkgs.nixlore.dev> <242084.rc1256027640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242084#discussion_r1257455395
X-GitHub-Login: ctheune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
> @@ -378,5 +418,33 @@ in
> [...]
> +    ];
> +
> +    systemd.timers.paperless-backup = {
> +      description = "paperless backup timer";
> +      wantedBy = [ "timers.target" ];
> +      timerConfig = {
> +        OnCalendar = cfg.backup.calendar;
> +        AccuracySec = "5m";

"inspiration" from the mysql backup timer. Happy to remove that if you want.
