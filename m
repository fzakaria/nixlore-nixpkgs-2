From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-git: fix make_deterministic_repo in submodules
Date: Mon, 16 Oct 2023 12:36:47 +0000
Message-ID: <249733.rc1360591117@nixpkgs.nixlore.dev>
In-Reply-To: <249733.patch.981754aba87c@nixpkgs.nixlore.dev>
References: <249733@nixpkgs.nixlore.dev> <249733.patch.981754aba87c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249733#discussion_r1360591117
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgit/nix-prefetch-git b/pkgs/build-support/fetchgit/nix-prefetch-git
> @@ -256,9 +256,15 @@ make_deterministic_repo(){
> [...]
> +	local dotgit_content=$(<.git)
> +	local dotgit_dir="${dotgit_content#gitdir: }"
> +    else
> +	local dotgit_dir=".git"
> +    fi
> +    pushd "$dotgit_dir"
> +        rm -rf logs/ hooks/ index FETCH_HEAD ORIG_HEAD refs/remotes/origin/HEAD config
> +    popd

This is not following our editorconfig and I would expect this to trigger a CI failure.
For anyone not having Refined GitHub, we are mixing tabs and spaces which also makes the indentation wrong when you don't have one tab equals 8 spaces.

Also I am not sure if shellcheck would complain about the local being twice in the diff but that's more on the nitty side.
