From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] plausible: init at 1.3.0
Date: Sat, 29 May 2021 15:37:56 +0000
Message-ID: <124055.rc641952301@nixpkgs.nixlore.dev>
In-Reply-To: <124055.rc639542878@nixpkgs.nixlore.dev>
References: <124055@nixpkgs.nixlore.dev> <124055.rc639542878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124055#discussion_r641952301
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/plausible/update.sh b/pkgs/servers/web-apps/plausible/update.sh
> @@ -0,0 +1,68 @@
> [...]
> +
> +echo "$package_json" \
> +  | jq '. + {"name":"plausible","version":"'$latest'"}' \
> +  | jq '.dependencies.tailwindcss = "'"$fixed_tailwind_version"'"' \
> +  | sed -e 's,../deps/,../../tmp/deps/,g' \
> +  > $dir/package.json
> +
> +tarball_meta="$(nix-prefetch-git https://github.com/plausible/analytics --rev "$latest" --quiet)"

Using `nix-prefetch-github` now :)
