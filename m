From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/freeswitch: Unit improvements and add fs_cli
Date: Fri, 05 Jun 2020 18:17:03 +0000
Message-ID: <89558.rc436088851@nixpkgs.nixlore.dev>
In-Reply-To: <89558.rc436088405@nixpkgs.nixlore.dev>
References: <89558@nixpkgs.nixlore.dev> <89558.rc436088405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89558#discussion_r436088851
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/freeswitch.nix b/nixos/modules/services/misc/freeswitch.nix
> @@ -95,9 +95,11 @@ in {
> [...]
>          ExecReload = "${pkg}/bin/fs_cli -x reloadxml";
> -        Restart = "always";
> +        Restart = "on-failure";
>          RestartSec = "5s";
> +        CPUSchedulingPolicy = "fifo";
>        };
>      };
> +    environment.systemPackages = pkg;

Oh, forgot to `git add` :/ Force-pushed it
