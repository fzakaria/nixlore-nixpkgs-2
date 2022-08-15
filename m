From: "cmoog" <cmoog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-runner: fix package layout and script patches
Date: Mon, 15 Aug 2022 14:32:02 +0000
Message-ID: <186325.rc945807779@nixpkgs.nixlore.dev>
In-Reply-To: <186325.rc945643224@nixpkgs.nixlore.dev>
References: <186325@nixpkgs.nixlore.dev> <186325.rc945643224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186325#discussion_r945807779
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

I agree that could be cleaner. What should we do about the root dir in `env.sh` then? It's called in `config.sh` before the dotnet package in invoked at all. We'd need to hardcode the runner root default in both places, which actually feels worse. For reference: https://github.com/actions/runner/blob/main/src/Misc/layoutroot/env.sh
