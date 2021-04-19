From: "ilian" <ilian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] oci-image: init scripts to build and upload image
Date: Mon, 19 Apr 2021 16:19:31 +0000
Message-ID: <119856.rc615992852@nixpkgs.nixlore.dev>
In-Reply-To: <119856.rc615978379@nixpkgs.nixlore.dev>
References: <119856@nixpkgs.nixlore.dev> <119856.rc615978379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119856#discussion_r615992852
X-GitHub-Login: ilian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/maintainers/scripts/oci/create-image.sh b/nixos/maintainers/scripts/oci/create-image.sh
> @@ -0,0 +1,11 @@
> [...]
> +export NIXOS_CONFIG=$(dirname $(readlink -f $0))/../../../modules/virtualisation/oci-image.nix
> +
> +nix-build '<nixpkgs/nixos>' \
> +   -A config.system.build.OCIImage \
> +   --argstr system x86_64-linux \
> +   --option system-features kvm \
> +   -o oci-image \
> +   -j 8

It seems that NIX_BUILD_CORES is only available inside certain nix environments such as inside a nix-shell but not outside of those environments. I think it would be better to set the maximum number of jobs to auto, which should achieve the same result without relying on the environment.
