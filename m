From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/i2pd: add options, harden service
Date: Sun, 26 Mar 2023 23:10:18 +0000
Message-ID: <216642.rc1148667412@nixpkgs.nixlore.dev>
In-Reply-To: <216642.rc1147049569@nixpkgs.nixlore.dev>
References: <216642@nixpkgs.nixlore.dev> <216642.rc1147049569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216642#discussion_r1148667412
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

A crash can also be a sign of to little memory, so not restarting may cause outages. Also I am not sure what nixos-rebuild will do with that on top of my mind.
