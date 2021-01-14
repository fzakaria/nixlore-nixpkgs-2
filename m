From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nomad: init
Date: Thu, 14 Jan 2021 12:56:28 +0000
Message-ID: <105739.rc557375086@nixpkgs.nixlore.dev>
In-Reply-To: <105739.patch.1f8d0d771c27@nixpkgs.nixlore.dev>
References: <105739@nixpkgs.nixlore.dev> <105739.patch.1f8d0d771c27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105739#discussion_r557375086
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nomad.nix b/nixos/modules/services/networking/nomad.nix
> @@ -27,6 +27,17 @@ in
>          '';
>        };
>  
> +      enableDocker = mkOption {
> +        type = types.bool;
> +        default = true;

I'm not sure this should be a configuration option, since there's more than just the docker daemon running needed to launch containers with nomad (https://www.nomadproject.io/docs/drivers/docker#client-requirements). You have to enable the docker driver on clients.

Additionally, even if we keep this I think it should default to `false`, because there's no reason to enable docker on nomad servers, just clients since servers aren't going to launch containers.
