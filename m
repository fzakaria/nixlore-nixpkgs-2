From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/_6tunnel: init
Date: Thu, 06 May 2021 09:31:03 +0000
Message-ID: <121895.rc627256135@nixpkgs.nixlore.dev>
In-Reply-To: <121895.rc627191294@nixpkgs.nixlore.dev>
References: <121895@nixpkgs.nixlore.dev> <121895.rc627191294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121895#discussion_r627256135
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/6tunnel.nix b/nixos/modules/services/networking/6tunnel.nix
> @@ -0,0 +1,84 @@
> [...]
> +        after = [ "network.target" ];
> +        wantedBy = [ "multi-user.target" ];
> +        serviceConfig = {
> +          Restart = "always";
> +          RuntimeMaxSec = mkIf (tunnel.restart != null) tunnel.restart;
> +          User = user;
> +        };
> +        script = ''

`script` will run a shell which interprets this one line, so why not skip the shell part
