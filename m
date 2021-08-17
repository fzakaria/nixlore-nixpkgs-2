From: "dlesl" <dlesl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlang-ls: add updateScript
Date: Tue, 17 Aug 2021 15:23:18 +0000
Message-ID: <134269.rc690478641@nixpkgs.nixlore.dev>
In-Reply-To: <134269.rc689545215@nixpkgs.nixlore.dev>
References: <134269@nixpkgs.nixlore.dev> <134269.rc689545215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134269#discussion_r690478641
X-GitHub-Login: dlesl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/erlang-ls/default.nix b/pkgs/development/beam-modules/erlang-ls/default.nix
> @@ -45,4 +46,22 @@ rebar3Relx {
> [...]
>    };
> +  passthru.updateScript = writeScript "update.sh" ''
> +    #!/usr/bin/env nix-shell
> +    #! nix-shell -i bash -p common-updater-scripts coreutils git gnused gnutar gzip "rebar3WithPlugins { globalPlugins = [ beamPackages.rebar3-nix ]; }"
> +
> +    set -ox errexit
> +    latest=$(list-git-tags https://github.com/${owner}/${repo}.git | sed -n '/[\d\.]\+/p' | sort -V | tail -1)
> +    if [ "$latest" != "${version}" ]; then

fixed!
