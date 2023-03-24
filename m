From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/i2pd: add options, harden service
Date: Fri, 24 Mar 2023 02:11:24 +0000
Message-ID: <216642.rc1147049569@nixpkgs.nixlore.dev>
In-Reply-To: <216642.patch.d54587e0301d@nixpkgs.nixlore.dev>
References: <216642@nixpkgs.nixlore.dev> <216642.patch.d54587e0301d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216642#discussion_r1147049569
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/i2pd.nix b/nixos/modules/services/networking/i2pd.nix
> @@ -698,8 +781,39 @@ in
>        {
>          User = "i2pd";
>          WorkingDirectory = homeDir;
> -        Restart = "on-abort";
>          ExecStart = "${cfg.package}/bin/i2pd ${i2pdFlags}";
> +        ## Auto restart
> +        Restart = if cfg.autoRestart then "on-failure" else "no";

A service should always be restarted unless we have a good reason not to
