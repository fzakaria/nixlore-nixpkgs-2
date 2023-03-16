From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos: public evalSystemConfiguration interface
Date: Thu, 16 Mar 2023 06:35:52 +0000
Message-ID: <221109.rc1138185418@nixpkgs.nixlore.dev>
In-Reply-To: <221109.patch.d31dfbfd13ce@nixpkgs.nixlore.dev>
References: <221109@nixpkgs.nixlore.dev> <221109.patch.d31dfbfd13ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221109#discussion_r1138185418
X-GitHub-Login: blaggacao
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

I understand `<nixpkgs/nixos>` (i.e. `nixpkgs/nixos/default.nix`) has the sole purpose of making `<>`-style invocations ux-friendly. Still, the now official entrypoint is `nixos/lib`.
