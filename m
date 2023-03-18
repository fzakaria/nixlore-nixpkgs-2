From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos: public evalSystemConfiguration interface
Date: Sat, 18 Mar 2023 20:15:01 +0000
Message-ID: <221109.rc1141144630@nixpkgs.nixlore.dev>
In-Reply-To: <221109.rc1138185418@nixpkgs.nixlore.dev>
References: <221109@nixpkgs.nixlore.dev> <221109.rc1138185418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221109#discussion_r1141144630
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

I think from an UX perspective `nix-build '<nixpkgs/nixos>'` is already pretty clean it deconstructs nicely into plain english:

> Build Nixpkgs' NixOS with Nix.

`nix-build '<nixpkgs/nixos/lib>'` has got some semantic ambiguity from that angle, because it's not obvious that `<nixpkgs/nixos>` is implemented as _namespacing_, too. However, when using `attrs`, i.e. `nixpkgs.nixos.lib.evalSystemConfig` that _namespacing_ aspect is predominant and self-evident.
