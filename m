From: "dschrempf" <dschrempf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] update nextcloud.nix to change log type
Date: Sat, 27 Nov 2021 12:44:39 +0000
Message-ID: <141018.rc757777917@nixpkgs.nixlore.dev>
In-Reply-To: <141018.rc747382253@nixpkgs.nixlore.dev>
References: <141018@nixpkgs.nixlore.dev> <141018.rc747382253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141018#discussion_r757777917
X-GitHub-Login: dschrempf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -84,6 +84,16 @@ in {
> [...]
>      };
> +    logType = mkOption {
> +      type = types.enum [ "syslog" "file" "systemd" "errorlog" ];
> +      default = "syslog";
> +      description = "Log driver used for nextcloud logging. Possible options: errorlog, file, syslog or systemd (see https://docs.nextcloud.com/server/latest/admin_manual/configuration_server/logging_configuration.html).";
> +    };
> +    logFile = mkOption {
> +      type = types.str;

If we set this to `null` by default, we also have to amend the strings below `${optionalString ...}`.
