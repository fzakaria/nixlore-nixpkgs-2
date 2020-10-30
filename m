From: "AluisioASG" <AluisioASG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] iosevka: 3.2.2 -> 3.7.1
Date: Fri, 30 Oct 2020 16:16:13 +0000
Message-ID: <99004.rc515215478@nixpkgs.nixlore.dev>
In-Reply-To: <99004.rc514460168@nixpkgs.nixlore.dev>
References: <99004@nixpkgs.nixlore.dev> <99004.rc514460168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99004#discussion_r515215478
X-GitHub-Login: AluisioASG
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

Well, that does indeed simplify things a lot. I had to use a tarball though, as node2nix doesn't perform a shallow fetch and Iosevka's repo is 1GB+ in size.
