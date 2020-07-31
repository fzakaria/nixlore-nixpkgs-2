From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/gitea: update service configuration
Date: Fri, 31 Jul 2020 11:34:46 +0000
Message-ID: <94291.rc463559029@nixpkgs.nixlore.dev>
In-Reply-To: <94291.patch.31ce2636a421@nixpkgs.nixlore.dev>
References: <94291@nixpkgs.nixlore.dev> <94291.patch.31ce2636a421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94291#discussion_r463559029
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

What is your use case for permissions other than `666`? I'm not sure this actually needs an option. **If** it isn't common to change the value the sysadmin can add `services.gitea.settings.UNIX_SOCKET_PERMISSION = "666";`.
