From: "lbpdt" <lbpdt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools.buildLayeredImage: support fromImage
Date: Sat, 13 Mar 2021 00:05:49 +0000
Message-ID: <115857.rc593518410@nixpkgs.nixlore.dev>
In-Reply-To: <115857.rc592761377@nixpkgs.nixlore.dev>
References: <115857@nixpkgs.nixlore.dev> <115857.rc592761377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115857#discussion_r593518410
X-GitHub-Login: lbpdt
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

That makes more sense, yes.

I moved the `fromImage` untar to `stream_layered_image.py` where I create a temporary folder to extract the archive.
