From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hedgedoc: refactor to reduce option count
Date: Mon, 16 Oct 2023 08:34:39 +0000
Message-ID: <244941.rc1360313915@nixpkgs.nixlore.dev>
In-Reply-To: <244941.rc1359833338@nixpkgs.nixlore.dev>
References: <244941@nixpkgs.nixlore.dev> <244941.rc1359833338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244941#discussion_r1360313915
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/hedgedoc.nix b/nixos/modules/services/web-apps/hedgedoc.nix
> @@ -1028,45 +227,91 @@ in
> [...]
> +        '';
>        serviceConfig = {
> -        WorkingDirectory = cfg.workDir;
> -        StateDirectory = [ cfg.workDir cfg.settings.uploadsPath ];
> -        ExecStart = "${lib.getExe cfg.package}";
> -        EnvironmentFile = mkIf (cfg.environmentFile != null) [ cfg.environmentFile ];
> +        User = name;
> +        Group = name;

While the service doesn't require a stable UID and GID by itself, I've had a hard time trying to let nginx be part of the group of a DynamicUser, in order to be able to talk to its UNIX socket. https://github.com/systemd/systemd/issues/7253
