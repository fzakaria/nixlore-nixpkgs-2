From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/gitea: update service configuration
Date: Sun, 02 Aug 2020 01:41:58 +0000
Message-ID: <94291.rc464018949@nixpkgs.nixlore.dev>
In-Reply-To: <94291.rc463559029@nixpkgs.nixlore.dev>
References: <94291@nixpkgs.nixlore.dev> <94291.rc463559029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94291#discussion_r464018949
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
> @@ -206,6 +206,18 @@ in
> [...]
>  
> +      enableSocket = mkOption {
> +        type = types.bool;
> +        default = false;
> +        description = "Configure Gitea to listen on a unix socket instead of the default TCP port.";
> +      };
> +
> +      permSocket = mkOption {

I still think this isn't necessary and `services.gitea.settings.UNIX_SOCKET_PERMISSION = "666";` is sufficient to cover this.
