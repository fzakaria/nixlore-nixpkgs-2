From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] opentracker: add overridable build flags
Date: Mon, 27 Feb 2023 23:22:22 +0000
Message-ID: <156795.rc1119416475@nixpkgs.nixlore.dev>
In-Reply-To: <156795.patch.78de9cd7c39a@nixpkgs.nixlore.dev>
References: <156795@nixpkgs.nixlore.dev> <156795.patch.78de9cd7c39a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156795#discussion_r1119416475
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/opentracker/update.sh b/pkgs/applications/networking/p2p/opentracker/update.sh
> @@ -0,0 +1,49 @@
> [...]
> +
> +new_sha256=$(nix-prefetch-git --rev "$new_rev" "$git_dir" | jq -r .sha256)
> +update-source-version "$pkg" \
> +    "$new_version" \
> +    "$new_sha256" \
> +    --rev="$new_rev"
> +git add "$nix_file"
> +git commit --verbose --message "$pkg: $old_version -> $new_version"

Most other updaters do not automatically commit and I would assume that this is a bit unexpected for most toolings.
