From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] podman: add nvidia runtime support
Date: Wed, 06 Jan 2021 10:49:23 +0000
Message-ID: <108547.rc552502901@nixpkgs.nixlore.dev>
In-Reply-To: <108547.rc552402068@nixpkgs.nixlore.dev>
References: <108547@nixpkgs.nixlore.dev> <108547.rc552402068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108547#discussion_r552502901
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/podman.nix b/nixos/modules/virtualisation/podman.nix
> @@ -74,25 +82,50 @@ in
> [...]
> +        {
> +          assertion = cfg.enableNvidia -> !config.virtualisation.docker.enableNvidia;
> +          message = "Option enableNvidia conflicts with docker.enableNvidia";
> +        }
> +      ];
> +    }
> +    (mkIf cfg.enableNvidia {
> +      environment.etc."nvidia-container-runtime/config.toml".source =

In particular `no-cgroups = true` for podman (rootless) and `no-cgroups = false` for docker and podman rootful.
