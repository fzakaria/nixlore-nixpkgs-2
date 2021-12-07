From: "nivadis" <nivadis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] update nextcloud.nix to change log type
Date: Tue, 07 Dec 2021 08:42:12 +0000
Message-ID: <141018.rc763759392@nixpkgs.nixlore.dev>
In-Reply-To: <141018.rc747382253@nixpkgs.nixlore.dev>
References: <141018@nixpkgs.nixlore.dev> <141018.rc747382253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141018#discussion_r763759392
X-GitHub-Login: nivadis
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

I'm open to everything and would be glad if this could be solved soon, because everything is an improvement 😉
