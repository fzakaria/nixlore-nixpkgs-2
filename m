From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] iosevka: 3.2.2 -> 3.7.1
Date: Thu, 29 Oct 2020 18:00:30 +0000
Message-ID: <99004.rc514460168@nixpkgs.nixlore.dev>
In-Reply-To: <99004.patch.e237f23b6afc@nixpkgs.nixlore.dev>
References: <99004@nixpkgs.nixlore.dev> <99004.patch.e237f23b6afc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99004#discussion_r514460168
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/iosevka/update.sh b/pkgs/data/fonts/iosevka/update.sh
> @@ -0,0 +1,43 @@
> [...]
> +src_hash=$(nix-prefetch-url --unpack "https://github.com/be5invis/Iosevka/archive/v$new_version.tar.gz")
> +update_srcs "$new_version" "$src_hash" "0000000000000000000000000000000000000000000000000000"
> +bin_hash=$({ nix-build "$nixpkgs" --no-out-link -A iosevka-bin 2>&1 || true; } | awk -F: '/got:/ { print $3; }')
> +update_srcs "$new_version" "$src_hash" "$bin_hash"
> +
> +# Rebuild package.json for the new version.
> +package_json=$(nix-build "$nixpkgs" --no-out-link -A iosevka.src)/package.json
> +jq '{name: "iosevka-build-deps", version, dependencies}' "$package_json" >package.json

I think what I get from here is that it's not available on npm? That's why you can't put it in `node-packages.json`? If so, you should know it's possible to do this:

https://github.com/NixOS/nixpkgs/blob/a38590d91ce79e56d1bae79c5824008e906813ef/pkgs/development/node-packages/node-packages.json#L145

And you then will need only to update the version tag there every once in a while.. If that will be possible, you should be able to remove a lot of moving parts from these derivations.
