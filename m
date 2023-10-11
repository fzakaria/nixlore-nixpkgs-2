From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nixos-containers: add restartIfChanged option
Date: Wed, 11 Oct 2023 02:51:25 +0000
Message-ID: <260291.rc1353906778@nixpkgs.nixlore.dev>
In-Reply-To: <260291.patch.fd7daf9fc47e@nixpkgs.nixlore.dev>
References: <260291@nixpkgs.nixlore.dev> <260291.patch.fd7daf9fc47e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260291#discussion_r1353906778
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/nixos-containers.nix b/nixos/modules/virtualisation/nixos-containers.nix
> @@ -822,12 +830,16 @@ in
> [...]
> +            } // (
> +            optionalAttrs containerConfig.restartIfChanged
> +              {
> +                restartTriggers = [
> +                  containerConfig.path
> +                  config.environment.etc."${configurationDirectoryName}/${name}.conf".source
> +                ];
> +                restartIfChanged = true;

I think setting `restartIfChanged = containerConfig.restartIfChanged` is enough.  There is no need to change `restartTriggers`.
