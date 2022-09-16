From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] tandoor-recipes: init at 1.4.1
Date: Fri, 16 Sep 2022 18:04:52 +0000
Message-ID: <191532.rc973274436@nixpkgs.nixlore.dev>
In-Reply-To: <191532.patch.6a1359e4a236@nixpkgs.nixlore.dev>
References: <191532@nixpkgs.nixlore.dev> <191532.patch.6a1359e4a236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191532#discussion_r973274436
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tandoor-recipes/update.sh b/pkgs/applications/misc/tandoor-recipes/update.sh
> @@ -0,0 +1,44 @@
> [...]
> +    version="$(wget -O- "${TOKEN_ARGS[@]}" "https://api.github.com/repos/TandoorRecipes/recipes/releases?per_page=1" | jq -r '.[0].tag_name')"
> +fi
> +
> +package_src="https://raw.githubusercontent.com/TandoorRecipes/recipes/$version"
> +
> +src_hash=$(nix-prefetch-github TandoorRecipes recipes --rev "${version}" | jq -r .sha256)
> +
> +wget "${TOKEN_ARGS[@]}" "$package_src/vue/package.json" -O tandoor-recipes-package.json

Should not be needed since we are not using `mkYarnPackage`.
