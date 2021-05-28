From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] oci-image: init scripts to build and upload image
Date: Fri, 28 May 2021 20:43:27 +0000
Message-ID: <119856.rc641806210@nixpkgs.nixlore.dev>
In-Reply-To: <119856.patch.371cebacb563@nixpkgs.nixlore.dev>
References: <119856@nixpkgs.nixlore.dev> <119856.patch.371cebacb563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119856#discussion_r641806210
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/maintainers/scripts/oci/upload-image.sh b/nixos/maintainers/scripts/oci/upload-image.sh
> @@ -0,0 +1,98 @@
> [...]
> +    -c "$root_ocid" \
> +    --namespace "$bucket_ns" \
> +    --bucket-name "$bucket" \
> +    --name nixos.qcow2 \
> +    --operating-system NixOS \
> +    --source-image-type QCOW2 \
> +    --launch-mode PARAVIRTUALIZED \
> +    --display-name NixOS \

This is not very much metadata. Can we add more, or am I missing it? For example:

* exact version of the channel used to build it
* any relevant filesystem information
* who built it and when
* perhaps a version number for the metadata itself, so we could add more types of images another time and not break automated integrations
