From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/minio: replace deprecated variables
Date: Sat, 22 May 2021 03:03:03 +0000
Message-ID: <123834.rc637344693@nixpkgs.nixlore.dev>
In-Reply-To: <123834.rc637166877@nixpkgs.nixlore.dev>
References: <123834@nixpkgs.nixlore.dev> <123834.rc637166877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123834#discussion_r637344693
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/minio.nix b/nixos/modules/services/web-servers/minio.nix
> @@ -29,23 +35,18 @@ in
> [...]
> -        <literal>configDir</literal> directory.
> +        The access key for the root user.
>        '';
>      };
> 
> -    secretKey = mkOption {
> -      default = "";
> +    rootPassword = mkOption {

I think [these](https://github.com/NixOS/nixpkgs/blob/d42cd445dde587e9a993cd9434cb43da07c4c5de/nixos/modules/services/security/oauth2_proxy.nix#L550) [two](https://github.com/NixOS/nixpkgs/blob/7968281008dfa46f83e213a3a64eca65562086b2/nixos/modules/services/web-apps/miniflux.nix#L54) descriptions work well when combined with `EnvironmentFile`. Does that seem like a good solution to you too?
