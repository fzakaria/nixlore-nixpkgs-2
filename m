From: "TilCreator" <TilCreator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] oci-image: init scripts to build and upload image
Date: Mon, 28 Feb 2022 14:19:45 +0000
Message-ID: <119856.rc815930343@nixpkgs.nixlore.dev>
In-Reply-To: <119856.patch.371cebacb563@nixpkgs.nixlore.dev>
References: <119856@nixpkgs.nixlore.dev> <119856.patch.371cebacb563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119856#discussion_r815930343
X-GitHub-Login: TilCreator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/maintainers/scripts/oci/upload-image.sh b/nixos/maintainers/scripts/oci/upload-image.sh
> @@ -0,0 +1,98 @@
> [...]
> +
> +EOF
> +
> +qcow="oci-image/nixos.qcow2"
> +if [ ! -f "$qcow" ]; then
> +    echo "OCI image $qcow does not exist"
> +    echo "Building image with create-image.sh"
> +    "$script_dir/create-image.sh"

This call is missing the required argument of `create-image.sh`
