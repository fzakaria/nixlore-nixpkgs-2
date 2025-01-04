From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Provide NixOS module option to enable the paperless exporter.
Date: Sat, 04 Jan 2025 13:08:11 +0000
Message-ID: <242084.rc1903096926@nixpkgs.nixlore.dev>
In-Reply-To: <242084.rc1900910605@nixpkgs.nixlore.dev>
References: <242084@nixpkgs.nixlore.dev> <242084.rc1900910605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242084#discussion_r1903096926
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
> @@ -439,5 +489,37 @@ in
> [...]
> +    systemd.timers.paperless-exporter = lib.mkIf (cfg.exporter.onCalendar != null) {
> +      description = "paperless exporter timer";
> +      wantedBy = [ "timers.target" ];
> +      timerConfig = {
> +        OnCalendar = cfg.exporter.onCalendar;
> +        AccuracySec = "5m";
> +      };
> +    };

You'd use mkIf with a custom condition anyways.
