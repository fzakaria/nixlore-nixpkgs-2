From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scala-cli: 0.1.5 -> 0.1.6, add updater script
Date: Mon, 30 May 2022 18:56:39 +0000
Message-ID: <175496.rc885036384@nixpkgs.nixlore.dev>
In-Reply-To: <175496.patch.567b83ebbd99@nixpkgs.nixlore.dev>
References: <175496@nixpkgs.nixlore.dev> <175496.patch.567b83ebbd99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175496#discussion_r885036384
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/scala-cli/update.nix b/pkgs/development/tools/build-managers/scala-cli/update.nix
> @@ -0,0 +1,37 @@
> [...]
> +    platform_assets+=($asset_object)
> +  done
> +
> +  printf '%s\n' "''${platform_assets[@]}" | \
> +    jq -s "map ( { (.platform): . | del(.platform) }) | add" | \
> +    jq --arg version $latest_version \
> +      '{ version: $version, assets: . }' > $sources_json
> +''

do you really want to make this script writable to store? I think maybe using script with nix shebang would be better option for this. For instance this is what we use to update elm https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/elm/update.sh
