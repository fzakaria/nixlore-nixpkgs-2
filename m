From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hedgedoc: refactor to reduce option count
Date: Sun, 15 Oct 2023 08:35:19 +0000
Message-ID: <244941.rc1359833338@nixpkgs.nixlore.dev>
In-Reply-To: <244941.patch.abe468822f04@nixpkgs.nixlore.dev>
References: <244941@nixpkgs.nixlore.dev> <244941.patch.abe468822f04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244941#discussion_r1359833338
X-GitHub-Login: hmenke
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

Does this service require stable UID and GID or could it be run as `DynamicUser`?
