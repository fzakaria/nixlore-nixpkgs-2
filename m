From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] osquery: re-init at 5.5.1
Date: Thu, 22 Dec 2022 01:08:15 +0000
Message-ID: <201562.rc1054989437@nixpkgs.nixlore.dev>
In-Reply-To: <201562.r1226974059@nixpkgs.nixlore.dev>
References: <201562@nixpkgs.nixlore.dev> <201562.r1226974059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201562#discussion_r1054989437
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/osquery/default.nix b/nixos/modules/services/monitoring/osquery/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +
> +        mkdir -p $(dirname ${escapeShellArg cfg.flags.database_path})
> +        mkdir -p $(dirname ${escapeShellArg cfg.flags.pidfile})
> +      '';
> +      serviceConfig = {
> +        ExecStart = "${pkgs.osquery}/bin/osqueryd --flagfile ${flags.flagfile}";
> +        KillMode = "process";
> +        KillSignal = "SIGTERM";

this is already the default as part of `man systemd.kill`
