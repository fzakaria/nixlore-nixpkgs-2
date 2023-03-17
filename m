From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos: public evalSystemConfiguration interface
Date: Fri, 17 Mar 2023 00:19:59 +0000
Message-ID: <221109.rc1139479249@nixpkgs.nixlore.dev>
In-Reply-To: <221109.rc1138185418@nixpkgs.nixlore.dev>
References: <221109@nixpkgs.nixlore.dev> <221109.rc1138185418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221109#discussion_r1139479249
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/maintainers/scripts/gce/create-gce.sh b/nixos/maintainers/scripts/gce/create-gce.sh
> @@ -7,9 +7,9 @@ BUCKET_NAME="${BUCKET_NAME:-nixos-cloud-images}"
>  TIMESTAMP="$(date +%Y%m%d%H%M)"
>  export TIMESTAMP
> 
> -nix-build '<nixpkgs/nixos/lib/eval-config.nix>' \
> +nix-build '<nixpkgs/nixos>' \
>     -A config.system.build.googleComputeImage \
> -   --arg modules "[ <nixpkgs/nixos/modules/virtualisation/google-compute-image.nix> ]" \
> +   --arg configuration "<nixpkgs/nixos/modules/virtualisation/google-compute-image.nix>" \

Flakes shouldn't have stopped us from providing a better entrypoint that's pure and clean (wow, that sounds weird) and supports the old-cli `--arg` options. We might consider `__functor` on `<nixpkgs/nixos/lib>` for this, but I'm really not sure...
