From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] osquery: re-init at 5.5.1
Date: Wed, 05 Jul 2023 15:22:05 +0000
Message-ID: <201562.rc1253274691@nixpkgs.nixlore.dev>
In-Reply-To: <201562.rc1054989168@nixpkgs.nixlore.dev>
References: <201562@nixpkgs.nixlore.dev> <201562.rc1054989168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201562#discussion_r1253274691
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/osquery/default.nix b/nixos/modules/services/monitoring/osquery/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +        mkdir -p ${escapeShellArg cfg.flags.logger_path}
> +
> +        mkdir -p $(dirname ${escapeShellArg cfg.flags.database_path})
> +        mkdir -p $(dirname ${escapeShellArg cfg.flags.pidfile})
> +      '';
> +      serviceConfig = {
> +        ExecStart = "${pkgs.osquery}/bin/osqueryd --flagfile ${flags.flagfile}";
> +        KillMode = "process";

It's no longer a process.
