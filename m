From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] php.buildEnv: Provide a `dev` output with utilities pointing to us
Date: Wed, 19 May 2021 07:19:13 +0000
Message-ID: <123535.rc634974789@nixpkgs.nixlore.dev>
In-Reply-To: <123535.rc634815267@nixpkgs.nixlore.dev>
References: <123535@nixpkgs.nixlore.dev> <123535.rc634815267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123535#discussion_r634974789
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
> @@ -318,23 +321,46 @@ rec {
> [...]
> +            # main output
> +            if [ -e $output_path/nix-support/propagated-build-inputs ]; then
> +              rm $output_path/nix-support/propagated-build-inputs
> +              echo "$out" >> $output_path/nix-support/propagated-build-inputs
> +            fi
> +          done
> +        done
> +

Well, there are two reasons:
1. The naming of the `paths` attribute doesn't match the naming scheme for the rest of the outputs (`*Paths`). This could be resolved by renaming it in the argument list to `runCommand`.
2. The additional outputs are treated specially in regards to propagated build outputs. If we want to generalize it, we would still need a check to make sure we don't mess with the main output's `propagated-build-inputs` file.
