From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clojure: add passthru.updateScript
Date: Wed, 20 Oct 2021 09:14:49 +0000
Message-ID: <142266.rc732572459@nixpkgs.nixlore.dev>
In-Reply-To: <142266.patch.f661c6b18b39@nixpkgs.nixlore.dev>
References: <142266@nixpkgs.nixlore.dev> <142266.patch.f661c6b18b39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142266#discussion_r732572459
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/clojure/default.nix b/pkgs/development/interpreters/clojure/default.nix
> @@ -48,12 +48,26 @@ stdenv.mkDerivation rec {
> [...]
> +  passthru.updateScript = writeScript "update-babashka" ''
> +    #!/usr/bin/env nix-shell
> +    #!nix-shell -i bash -p curl common-updater-scripts jq
> +
> +    set -euo pipefail
> +
> +    # `jq -r '.[0].name'` results in `v0.0`
> +    readonly latest_version="$(curl -s "https://api.github.com/repos/clojure/brew-install/tags" | jq -r '.[1].name')"

Unauthenticated curl requests get easily rate limited.
