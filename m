From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Provide NixOS module option to enable the paperless exporter.
Date: Sat, 04 Jan 2025 12:05:25 +0000
Message-ID: <242084.rc1903088857@nixpkgs.nixlore.dev>
In-Reply-To: <242084.patch.865ab911551b@nixpkgs.nixlore.dev>
References: <242084@nixpkgs.nixlore.dev> <242084.patch.865ab911551b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242084#discussion_r1903088857
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
> @@ -439,5 +490,57 @@ in
> [...]
> +    systemd.tmpfiles.rules = [
> +      "d '${cfg.exporter.directory}' - ${cfg.user} ${config.users.users.${cfg.user}.group} - -"
> +    ];
> +
> +    systemd.services.paperless-exporter = {
> +      description = "paperless exporter service";
> +
> +      startAt = cfg.exporter.onCalendar;

```suggestion
      startAt = lib.defaultTo [] cfg.exporter.onCalendar;
```
Fixes error when `onCalendar = null`.
