From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hedgedoc: Do not set StateDirectory to an absolute path
Date: Wed, 22 Jun 2022 17:55:18 +0000
Message-ID: <177536.rc904076846@nixpkgs.nixlore.dev>
In-Reply-To: <177536.patch.becff5857960@nixpkgs.nixlore.dev>
References: <177536@nixpkgs.nixlore.dev> <177536.patch.becff5857960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177536#discussion_r904076846
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/hedgedoc.nix b/nixos/modules/services/web-apps/hedgedoc.nix
> @@ -1031,7 +1031,8 @@ in
>        '';
>        serviceConfig = {
>          WorkingDirectory = cfg.workDir;
> -        StateDirectory = [ cfg.workDir cfg.configuration.uploadsPath ];
> +        StateDirectory = [ (builtins.replaceStrings [ "/var/lib/"  ] [ "" ] cfg.workDir) ];

Why does this not use `removePrefix`? Now, if `/var/lib/` occurs twice in the string, that also gets removed.
