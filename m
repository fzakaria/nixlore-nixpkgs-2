From: "cmoog" <cmoog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-runner: fix package layout and script patches
Date: Sat, 20 Aug 2022 19:53:09 +0000
Message-ID: <186325.rc950734646@nixpkgs.nixlore.dev>
In-Reply-To: <186325.rc945643224@nixpkgs.nixlore.dev>
References: <186325@nixpkgs.nixlore.dev> <186325.rc945643224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186325#discussion_r950734646
X-GitHub-Login: cmoog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/continuous-integration/github-runner/default.nix b/pkgs/development/tools/continuous-integration/github-runner/default.nix
> @@ -224,21 +224,35 @@ stdenv.mkDerivation rec {
> [...]
> +    sed -i '2 i cd $RUNNER_ROOT' $out/lib/env.sh
> +    sed -i '2 i cd '$out/ $out/lib/config.sh
> +
> +    # Set default value for RUNNER_ROOT
> +    sed -i '2 i export RUNNER_ROOT="$\{RUNNER_ROOT:-$HOME/.github-runner}"' $out/lib/config.sh
> +    sed -i '3 i mkdir -p $RUNNER_ROOT' $out/lib/config.sh
> +    sed -i '2 i export RUNNER_ROOT="$\{RUNNER_ROOT:-$HOME/.github-runner}"' $out/lib/run.sh
> +

Thanks for the pointers. I've refactored the change to use those helper functions. Looks much cleaner now.

Given some quirks with bash quote escaping, I wasn't able to use `--set-default`, but `--run` did the trick.
