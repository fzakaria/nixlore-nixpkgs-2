From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] plausible: init at 1.3.0
Date: Wed, 26 May 2021 09:09:45 +0000
Message-ID: <124055.rc639542878@nixpkgs.nixlore.dev>
In-Reply-To: <124055.patch.85c7a4a20bc8@nixpkgs.nixlore.dev>
References: <124055@nixpkgs.nixlore.dev> <124055.patch.85c7a4a20bc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124055#discussion_r639542878
X-GitHub-Login: lheckemann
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

This seems somewhat error-prone: I wouldn't rely on `nix-prefetch-git` producing the same output as the tarball fetched by `fetchFromGitHub` — and it's very easy to miss if this does happen when updating, because of course it'll build successfully on the system where nix-prefetch-git ran! I'd prefer `nix-prefetch-url --unpack https://github.com/plausible/analytics/archive/"$latest".tar.gz --print-path` to get the hash and path.
