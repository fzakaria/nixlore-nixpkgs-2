From: "joshuajbennett" <joshuajbennett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockerTools: Improve caching for multiLayered docker builds
Date: Thu, 23 Jun 2022 20:31:03 +0000
Message-ID: <178497.rc905437604@nixpkgs.nixlore.dev>
In-Reply-To: <178497.rc905231906@nixpkgs.nixlore.dev>
References: <178497@nixpkgs.nixlore.dev> <178497.rc905231906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178497#discussion_r905437604
X-GitHub-Login: joshuajbennett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -952,15 +952,24 @@ rec {
> [...]
> +            else
> +              paths |
> +                jq -sR --argjson maxLayers $availableLayers '
> +                  rtrimstr("\n") | split("\n")
> +                  | (.[:$maxLayers-2] | map([.])) + [ .[$maxLayers-2:-1] ] + [ [.[-1]] ]
> +                  | map(select(length > 0))
> +                '
> +            fi

Agreed - the comment needed updating with this new method. Added!
