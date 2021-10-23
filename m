From: "nivadis" <nivadis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] update nextcloud.nix to change log type
Date: Sat, 23 Oct 2021 08:07:10 +0000
Message-ID: <141018.rc734940531@nixpkgs.nixlore.dev>
In-Reply-To: <141018.rc734733505@nixpkgs.nixlore.dev>
References: <141018@nixpkgs.nixlore.dev> <141018.rc734733505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141018#discussion_r734940531
X-GitHub-Login: nivadis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -84,6 +84,11 @@ in {
>        default = 2;
>        description = "Log level value between 0 (DEBUG) and 4 (FATAL).";
>      };
> +    logType = mkOption {
> +      type = types.str;
> +      default = "syslog";
> +      description = "log driver used, could be errorlog, file, syslog or systemd";

for file: (https://docs.nextcloud.com/server/latest/admin_manual/configuration_server/logging_configuration.html#file)
By default, a log file named nextcloud.log will be created in the directory which has been configured by the datadirectory parameter in config/config.php
