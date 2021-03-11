From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools.buildLayeredImage: support fromImage
Date: Thu, 11 Mar 2021 22:17:03 +0000
Message-ID: <115857.rc592761377@nixpkgs.nixlore.dev>
In-Reply-To: <115857.patch.aae858818291@nixpkgs.nixlore.dev>
References: <115857@nixpkgs.nixlore.dev> <115857.patch.aae858818291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115857#discussion_r592761377
X-GitHub-Login: roberth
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

This creates a store path for an intermediate value. If I read correctly, it is not retained as a reference in the final streamLayeredImage or buildLayeredImage output. Would it be possible to move this logic into streamLayeredImage? That way the intermediate files don't have to wait for gc and they don't need to be compressed and uploaded by `cachix push --watch` and Hercules CI.
