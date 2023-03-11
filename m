From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/gitea: add nginx configuration
Date: Sat, 11 Mar 2023 19:31:23 +0000
Message-ID: <218020.rc1133137631@nixpkgs.nixlore.dev>
In-Reply-To: <218020.rc1133137299@nixpkgs.nixlore.dev>
References: <218020@nixpkgs.nixlore.dev> <218020.rc1133137299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218020#discussion_r1133137631
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
> @@ -242,7 +250,8 @@ in
>  
>        enableUnixSocket = mkOption {
>          type = types.bool;
> -        default = false;
> +        default = if cfg.configureNginx then true else false;

Allows to automatically switch to using a socket if nginx configuration is active.
