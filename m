From: "ilian" <ilian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] oci-image: init scripts to build and upload image
Date: Sat, 29 May 2021 11:19:45 +0000
Message-ID: <119856.rc641925968@nixpkgs.nixlore.dev>
In-Reply-To: <119856.rc641806210@nixpkgs.nixlore.dev>
References: <119856@nixpkgs.nixlore.dev> <119856.rc641806210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119856#discussion_r641925968
X-GitHub-Login: ilian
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

Yes, I agree. I think this can be achieved similar to how EC2 images are built by creating a JSON manifest when buliding the image and passing this data to OCI: https://github.com/NixOS/nixpkgs/blob/6933d068c5d2fcff398e802f7c4e271bbdab6705/nixos/maintainers/scripts/ec2/amazon-image.nix#L86-L92

I think we should add some basic metadata such as the channel version without any metadata version number to the display name to avoid clutter, and include all verbose metadata to the Custom Image itself with [Resource Tags](https://docs.oracle.com/en-us/iaas/Content/General/Concepts/resourcetags.htm) which can be provided in the JSON format with the `oci` cli tool.
