From: "schnusch" <schnusch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] invidious: unstable-2021-11-08 -> unstable-2022-03-16
Date: Fri, 04 Mar 2022 06:38:10 +0000
Message-ID: <150898.rc819302288@nixpkgs.nixlore.dev>
In-Reply-To: <150898.rc818959421@nixpkgs.nixlore.dev>
References: <150898@nixpkgs.nixlore.dev> <150898.rc818959421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150898#discussion_r819302288
X-GitHub-Login: schnusch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/invidious/update.sh b/pkgs/servers/invidious/update.sh
> @@ -0,0 +1,89 @@
> [...]
> +    info "shard.lock did not change since $old_rev."
> +else
> +    info "Updating shards.nix..."
> +    crystal2nix -- "$git_dir/shard.lock"  # argv's index seems broken
> +
> +    lsquic_old_version=$(nix-instantiate --eval --strict --json -A "${pkg}.lsquic.version" '../../..' | jq -r)
> +    lsquic_new_version=$(nix eval --raw -f 'shards.nix' lsquic.rev \
> +        | sed -e 's/^v//' -e 's/-[0-9]*$//')

We must still strip the `v` when we put it in the *versions.json*. I would rather just strip it at the start to keep the variable "clean".
