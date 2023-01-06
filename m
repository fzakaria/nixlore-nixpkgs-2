From: "miangraham" <miangraham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/freshrss: fix permissions and add database test
Date: Fri, 06 Jan 2023 13:04:36 +0000
Message-ID: <209254.rc1063419424@nixpkgs.nixlore.dev>
In-Reply-To: <209254.rc1063416955@nixpkgs.nixlore.dev>
References: <209254@nixpkgs.nixlore.dev> <209254.rc1063416955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209254#discussion_r1063419424
X-GitHub-Login: miangraham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/freshrss.nix b/nixos/modules/services/web-apps/freshrss.nix
> @@ -116,12 +116,18 @@ in
> [...]
> +    };
> +  };
>  
>    config =
>      let
> -      systemd-hardening = {
> +      defaultServiceConfig = {
> +        ReadWritePaths = "$(cfg.dataDir)";

Also more of a side note, but even with the red log text above things seem to be working (tested with sqlite). You may not need this bit at all.
