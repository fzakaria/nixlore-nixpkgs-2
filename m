From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools.buildLayeredImage: support fromImage
Date: Fri, 12 Mar 2021 13:51:35 +0000
Message-ID: <115857.rc593186318@nixpkgs.nixlore.dev>
In-Reply-To: <115857.rc592761377@nixpkgs.nixlore.dev>
References: <115857@nixpkgs.nixlore.dev> <115857.rc592761377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115857#discussion_r593186318
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -757,6 +759,18 @@ rec {
> [...]
> +      } ''
> +        mkdir $out
> +        if [[ -n "$fromImage" ]]; then
> +          echo "Unpacking base image..."
> +          tar -C $out -xpf "$fromImage"
> +        fi
> +      '';
> +

It does, however I'd argue there may be a couple reasons why that's actually desirable: the base image will likely be hoisted on a 3rd party server, which could go down, delete the base image, or make it otherwise unavailable (e.g. Dockerhub DL limits).  So we probably do want to pull it into our nix store and nix binary cache for robustness.  Moreover, unlike the user application nix containers, which change whenever a nix package changes in the closure, the base image will only change when the user changes it in the nix expression, so it'll cause less churn on disk. 

EDIT: Actually, I misunderstood.  We already have the base image in the nix store from the `pullImage` anyways, so this is just a duplicate waste!  Your suggestion sounds :+1: to me!
