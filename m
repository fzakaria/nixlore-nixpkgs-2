From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] invidious: unstable-2021-11-08 -> unstable-2022-03-16
Date: Thu, 03 Mar 2022 18:41:01 +0000
Message-ID: <150898.rc818959421@nixpkgs.nixlore.dev>
In-Reply-To: <150898.patch.a4811f1fa3bb@nixpkgs.nixlore.dev>
References: <150898@nixpkgs.nixlore.dev> <150898.patch.a4811f1fa3bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150898#discussion_r818959421
X-GitHub-Login: infinisil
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

```suggestion
        | sed -e 's/-[0-9]*$//')
```
Then you don't need to re-add the `v` prefix in `lsquic.nix`. This should also have a comment explaining why this is needed, which is because [lsquic.cr](https://github.com/iv-org/lsquic.cr)'s versions track [lsquic](https://github.com/litespeedtech/lsquic)'s (see https://github.com/iv-org/lsquic.cr/blob/master/README.md?plain=1#L5), but if there are multiple lsquic.cr releases for the same lsquic one, they seem to add a `-<number>` suffix.
