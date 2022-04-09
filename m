From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos: shellhub-agent: support more options
Date: Sat, 09 Apr 2022 22:51:37 +0000
Message-ID: <167775.rc846688440@nixpkgs.nixlore.dev>
In-Reply-To: <167775.patch.fcb69a858359@nixpkgs.nixlore.dev>
References: <167775@nixpkgs.nixlore.dev> <167775.patch.fcb69a858359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167775#discussion_r846688440
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/shellhub-agent.nix b/nixos/modules/services/networking/shellhub-agent.nix
> @@ -1,31 +1,39 @@
> [...]
>      services.shellhub-agent = {
>  
> -      enable = mkOption {
> -        type = types.bool;
> -        default = false;
> +      enable = mkEnableOption ''
> +        Whether to enable the ShellHub Agent daemon, which allows
> +        secure remote logins.

`mkEnableOption` already adds the "Whether to enable" prefix: https://github.com/NixOS/nixpkgs/blob/master/lib/options.nix#L97.
