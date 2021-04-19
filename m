From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] oci-image: init scripts to build and upload image
Date: Mon, 19 Apr 2021 16:03:03 +0000
Message-ID: <119856.rc615978379@nixpkgs.nixlore.dev>
In-Reply-To: <119856.patch.c655cdb53639@nixpkgs.nixlore.dev>
References: <119856@nixpkgs.nixlore.dev> <119856.patch.c655cdb53639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119856#discussion_r615978379
X-GitHub-Login: SuperSandro2000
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

```suggestion
   -j$NIX_BUILD_CORES
```
Can this be used here?
