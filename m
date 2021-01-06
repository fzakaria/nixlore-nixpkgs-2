From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] podman: add nvidia runtime support
Date: Wed, 06 Jan 2021 11:25:42 +0000
Message-ID: <108547.rc552518871@nixpkgs.nixlore.dev>
In-Reply-To: <108547.rc552515926@nixpkgs.nixlore.dev>
References: <108547@nixpkgs.nixlore.dev> <108547.rc552515926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108547#discussion_r552518871
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/podman.nix b/nixos/modules/virtualisation/podman.nix
> @@ -120,16 +120,11 @@ in
> [...]
> -            ldconfig = "@${lib.getBin glibc}/bin/ldconfig";
> -            no-cgroups = true;
> -          };
> -        };
> +        pkgs.runCommandNoCC "" { } ''
> +          cp ${../../../pkgs/applications/virtualization/nvidia-docker/podman-config.toml} \
> +            $out/config.toml
> +          substituteInPlace $out/config.toml --subst-by-var glibcbin ${lib.getBin pkgs.glibc}

Done. Thanks for your patience.
