From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] podman: add nvidia runtime support
Date: Wed, 06 Jan 2021 11:18:45 +0000
Message-ID: <108547.rc552515926@nixpkgs.nixlore.dev>
In-Reply-To: <108547.patch.890a298409c4@nixpkgs.nixlore.dev>
References: <108547@nixpkgs.nixlore.dev> <108547.patch.890a298409c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108547#discussion_r552515926
X-GitHub-Login: zowoq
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

Move this to `nvidia-docker` with the docker `cp` and `substituteInPlace` then we should only need to source it here like the docker module does.

https://github.com/NixOS/nixpkgs/blob/e7fe577d9803885d1191c6612b95c246cb605dde/pkgs/applications/virtualization/nvidia-docker/default.nix#L62-L63

https://github.com/NixOS/nixpkgs/blob/9a63b3d3d61ca822aceeb4a994e8ef21a7593cc7/nixos/modules/virtualisation/docker.nix#L218-L220
