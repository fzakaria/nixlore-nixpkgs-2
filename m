From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib.types, formats: Introduce a new `secret` type and use it for generalized secret replacements in `pkgs.formats`
Date: Fri, 01 Jul 2022 18:56:58 +0000
Message-ID: <179471.rc912193619@nixpkgs.nixlore.dev>
In-Reply-To: <179471.patch.bfb95229728f@nixpkgs.nixlore.dev>
References: <179471@nixpkgs.nixlore.dev> <179471.patch.bfb95229728f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179471#discussion_r912193619
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -58,9 +59,121 @@ rec {
> [...]
> +                  ignored = "ignored attr";
> +                  relevant = {
> +                    secret = lib.mkSecret "/path/to/secret";
> +                  };
> +                }
> +              ];
> +            }
> +            -> { ".example[1].relevant.secret" = "/path/to/secret"; }   */

Instead of using strings for paths, use lists of strings instead. `jq` has functions for setting/getting based on a list of strings. This way we can be sure to not have any string escaping issues
