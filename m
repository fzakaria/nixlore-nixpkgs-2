From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] portableService: tooling to create portable service images
Date: Thu, 25 Aug 2022 19:36:46 +0000
Message-ID: <161278.rc955352267@nixpkgs.nixlore.dev>
In-Reply-To: <161278.rc954234481@nixpkgs.nixlore.dev>
References: <161278@nixpkgs.nixlore.dev> <161278.rc954234481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161278#discussion_r955352267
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

I just took a brief look but that already looks good
