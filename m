From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] portableService: tooling to create portable service images
Date: Wed, 24 Aug 2022 19:42:16 +0000
Message-ID: <161278.rc954234481@nixpkgs.nixlore.dev>
In-Reply-To: <161278.patch.499aebcf340f@nixpkgs.nixlore.dev>
References: <161278@nixpkgs.nixlore.dev> <161278.patch.499aebcf340f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161278#discussion_r954234481
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/portable-service/default.nix b/pkgs/build-support/portable-service/default.nix
> @@ -0,0 +1,118 @@
> [...]
> +        for ((n = 0; n < ''${#symlinkTargets[*]}; n++)); do
> +          target=''${symlinkTargets[$n]}
> +          symlink=''${symlinkNames[$n]}
> +          if test "$symlink" != "none"; then
> +              mkdir -p $(dirname "$out/$symlink")
> +              ln -sT "$target" "$out/$symlink"
> +          fi
> +        done

I would recommend to use nix code to generate this rather than relying on respliting bash variables.
