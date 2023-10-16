From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hedgedoc: refactor to reduce option count
Date: Mon, 16 Oct 2023 09:15:49 +0000
Message-ID: <244941.rc1360366860@nixpkgs.nixlore.dev>
In-Reply-To: <244941.rc1359833338@nixpkgs.nixlore.dev>
References: <244941@nixpkgs.nixlore.dev> <244941.rc1359833338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244941#discussion_r1360366860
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

I'll just mark this as resolved for now then.
