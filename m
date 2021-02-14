From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Extend nix-prefetch-git to support passing tree hashes as "rev"
Date: Sun, 14 Feb 2021 05:59:14 +0000
Message-ID: <104714.rc575758809@nixpkgs.nixlore.dev>
In-Reply-To: <104714.patch.6779902b32a2@nixpkgs.nixlore.dev>
References: <104714@nixpkgs.nixlore.dev> <104714.patch.6779902b32a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104714#discussion_r575758809
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgit/nix-prefetch-git b/pkgs/build-support/fetchgit/nix-prefetch-git
> @@ -149,7 +149,19 @@ checkout_hash(){
> [...]
> +
> +    local object_type=$(git cat-file -t "$hash")
> +    if [[ "$object_type" == "commit" ]]; then
> +        clean_git checkout -b "$branchName" "$hash" || return 1
> +    elif [[ "$object_type" == "tree" ]]; then
> +        clean_git config user.email "nix-prefetch-git@localhost"
> +        clean_git config user.name "nix-prefetch-git"
> +        commit_id=$(git commit-tree "$hash" -m "Commit created from tree hash $hash")

Should this be a local variable?
