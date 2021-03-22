From: "lbpdt" <lbpdt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools.buildLayeredImage: support fromImage
Date: Mon, 22 Mar 2021 12:42:47 +0000
Message-ID: <115857.rc598679529@nixpkgs.nixlore.dev>
In-Reply-To: <115857.rc598570943@nixpkgs.nixlore.dev>
References: <115857@nixpkgs.nixlore.dev> <115857.rc598570943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115857#discussion_r598679529
X-GitHub-Login: lbpdt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -821,6 +823,27 @@ rec {
> [...]
> +
> +        if ! (( $usedLayers < $maxLayers )); then
> +          echo >&2 "Error: usedLayers $usedLayers layers to store 'fromImage' and" \
> +                    "'extraCommands', but only maxLayers=$maxLayers were" \
> +                    "allowed. At least 1 layer is required to store contents."
> +          exit 1
> +        fi
> +        availableLayers=$(( maxLayers - usedLayers ))

Makes sense - I added that test in 81e382b
