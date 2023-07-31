From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/{dcgm,prometheus.exporters.dcgm}: init
Date: Mon, 31 Jul 2023 10:32:22 +0000
Message-ID: <246253.rc1279106485@nixpkgs.nixlore.dev>
In-Reply-To: <246253.patch.7e79ed2fed6c@nixpkgs.nixlore.dev>
References: <246253@nixpkgs.nixlore.dev> <246253.patch.7e79ed2fed6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246253#discussion_r1279106485
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/generic.nix b/pkgs/os-specific/linux/nvidia-x11/generic.nix
> @@ -118,6 +121,27 @@ let
> [...]
> +        }
> +        else throw "libnvidia_nscq is not supported on ${stdenv.hostPlatform.system}";
> +      src = fetchzip {
> +        inherit (args) hash;
> +        url = "https://developer.download.nvidia.com/compute/nvidia-driver/redist/libnvidia_nscq/linux-${args.arch}/libnvidia_nscq-linux-${args.arch}-${nscqVersion}-archive.tar.xz";
> +      };
> +    in
> +      lib.optionalString isLinux "${src}";

I believe this will break the `i686-linux` `legacy_390` driver, since it will throw an error for that architecture
