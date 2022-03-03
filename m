From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] invidious: unstable-2021-11-08 -> unstable-2022-03-16
Date: Thu, 03 Mar 2022 18:28:12 +0000
Message-ID: <150898.rc818948663@nixpkgs.nixlore.dev>
In-Reply-To: <150898.patch.a4811f1fa3bb@nixpkgs.nixlore.dev>
References: <150898@nixpkgs.nixlore.dev> <150898.patch.a4811f1fa3bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150898#discussion_r818948663
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/invidious/update.sh b/pkgs/servers/invidious/update.sh
> @@ -0,0 +1,89 @@
> [...]
> +
> +if git -C "$git_dir" diff-tree --quiet "${old_rev}..${new_rev}" -- 'shard.lock'; then
> +    info "shard.lock did not change since $old_rev."
> +else
> +    info "Updating shards.nix..."
> +    crystal2nix -- "$git_dir/shard.lock"  # argv's index seems broken
> +
> +    lsquic_old_version=$(nix-instantiate --eval --strict --json -A "${pkg}.lsquic.version" '../../..' | jq -r)

Same here
