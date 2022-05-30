From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scala-cli: 0.1.5 -> 0.1.6, add updater script
Date: Mon, 30 May 2022 21:26:23 +0000
Message-ID: <175496.rc885083179@nixpkgs.nixlore.dev>
In-Reply-To: <175496.rc885036384@nixpkgs.nixlore.dev>
References: <175496@nixpkgs.nixlore.dev> <175496.rc885036384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175496#discussion_r885083179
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

well I think running a plain shell script is a bit simpler. also I assume this script is not really useful outside of nixpkgs maintenance. But there are no rules for this as far as I know. You can keep this as is. I would personally create shell script that is using nix-shell myself but ultimately you'll be one working with this not me.
