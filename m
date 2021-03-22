From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools.buildLayeredImage: support fromImage
Date: Mon, 22 Mar 2021 09:59:04 +0000
Message-ID: <115857.rc598570943@nixpkgs.nixlore.dev>
In-Reply-To: <115857.patch.aae858818291@nixpkgs.nixlore.dev>
References: <115857@nixpkgs.nixlore.dev> <115857.patch.aae858818291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115857#discussion_r598570943
X-GitHub-Login: roberth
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

Could you add a test case that uses the maximum number of layers (ie it has too many store paths for the given `maxLayers` value) and make sure that the resulting image has `maxLayers` layers?
